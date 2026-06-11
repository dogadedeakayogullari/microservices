# Microservice Odev Projesi

Bu proje 3 alt projeden olusur:

1. `config-server`: Merkezi konfigurasyon sunucusu.
2. `eureka-server`: Servis kesfi icin Eureka server.
3. `product-service`: PostgreSQL'e baglanan urun microservice'i.

## 1. PostgreSQL ve pgAdmin

pgAdmin'de `Servers > PostgreSQL > Databases` uzerinde sag tiklayip `Query Tool` ac.

Eger `postgres` veritabani icindeysen su SQL'i calistir:

```sql
CREATE DATABASE micro_odev;
```

Sonra soldan `micro_odev` veritabanini sec, `Query Tool` ac ve sunu calistir:

```sql
CREATE TABLE IF NOT EXISTS products (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock INTEGER NOT NULL
);

INSERT INTO products (name, price, stock)
VALUES
    ('Laptop', 35000.00, 8),
    ('Mouse', 450.00, 40),
    ('Keyboard', 1250.00, 18);
```

Kullanici adi veya sifren farkliysa `config-repo/product-service.yml` icindeki `username` ve `password` alanlarini degistir.

## 2. Calistirma Sirasi

Terminalde proje klasorune gir:

```bash
cd outputs/microservice-odev
```

Once tum projeyi derle:

```bash
mvn clean package
```

1. Config server:

```bash
mvn -pl config-server spring-boot:run
```

2. Yeni terminalde Eureka server:

```bash
mvn -pl eureka-server spring-boot:run
```

3. Yeni terminalde Product service:

```bash
mvn -pl product-service spring-boot:run
```

## 3. Kontrol Linkleri

Config server product-service ayarlarini veriyor mu?

```text
http://localhost:8888/product-service/default
```

Eureka paneli:

```text
http://localhost:8761
```

Product API:

```text
GET    http://localhost:8081/api/products
GET    http://localhost:8081/api/products/1
POST   http://localhost:8081/api/products
PUT    http://localhost:8081/api/products/1
DELETE http://localhost:8081/api/products/1
```

POST ornegi:

```json
{
  "name": "Monitor",
  "price": 7500.00,
  "stock": 12
}
```

## 4. Ogretmene Anlatim

`product-service` kendi `application.yml` dosyasinda sadece uygulama adini ve config server adresini bilir. PostgreSQL, port ve Eureka ayarlari `config-repo/product-service.yml` dosyasindan gelir. Boylece ayarlar merkezi olarak config server uzerinden yonetilir.
