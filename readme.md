Copy env.sample to .env and change values if necessary.

Then `docker compose up --build -d`

You may also need to do a `chmod -R 777 ./html` because i haven't had time to fix file permissions yet


sed "s/,0x,/,'',/g" database.sql > database_fixed.sql
// then in database_fixed.sql, you will need to replace urls as well

search and replace https://cima.anyday.dev  http://192.168...

docker cp database_fixed.sql cima-mysql-1:/database.sql
docker exec -it cima-mysql-1 bash
mysql -u root -prootpass --init-command="SET SESSION sql_mode='ALLOW_INVALID_DATES,NO_ENGINE_SUBSTITUTION';" wp < database.sql


docker exec -it cima-mysql-1 mysql -u root -prootpass --init-command="SET SESSION sql_mode='ALLOW_INVALID_DATES,NO_ENGINE_SUBSTITUTION';" wp < database.sql


SELECT option_name, option_value FROM SERVMASK_PREFIX_options WHERE option_name IN ('siteurl', 'home');
