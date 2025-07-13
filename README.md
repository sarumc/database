# database

Build
```
podman build --build-arg USERNAME= --build-arg PASSWORD= --build-arg DATABASE= -t database .
```

Run
```
podman run -d --name mydb -p 3306:3306 database:latest
```
