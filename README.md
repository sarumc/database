# database

Build
```
docker build \
    --build-arg USERNAME=<username> \
    --build-arg PASSWORD=<pass> \
    --build-arg DATABASE=<database_name> \
    -t database .
```

Run
```
docker run -d --name mydb -p 3306:3306 database:latest
```
