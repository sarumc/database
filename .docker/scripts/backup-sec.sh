#!/bin/sh

# Generate ECC private key
openssl ecparam -genkey -name prime256v1 -noout -out private.key

# Generate ECC public key from the private key
openssl ec -in private.key -pubout -out public.key

# Generate a shared secret using the private key and the public key
shared_secret=$(openssl pkeyutl -derive -inkey private.key -peerkey public.key)

# Dump the database
mysqldump -h database -u"${DB_USER}" -p"${DB_PASSWORD}" "${DB_NAME}" > "/backup/backup_$(date +%Y%m%d).sql"

# Use the shared secret as the key for AES encryption
printf "%s" "$shared_secret" | openssl enc -aes-256-cbc -salt -in "/backup/backup_$(date +%Y%m%d).sql" -out "/backup/backup_$(date +%Y%m%d).sql.enc"

# Remove the original, unencrypted backup file
rm "/backup/backup_$(date +%Y%m%d).sql"