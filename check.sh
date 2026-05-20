docker exec -it cima-mysql-1 mysql -u root -prootpass wp -e "show tables;"
docker exec -it cima-mysql-1 mysql -u root -prootpass wp -e "select count(*) from SERVMASK_PREFIX_usermeta;"
docker exec -it cima-mysql-1 mysql -u root -prootpass wp -e "SELECT option_name, option_value FROM SERVMASK_PREFIX_options WHERE option_name IN ('siteurl', 'home');"
