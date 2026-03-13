#! /bin/bash
# PSQL="psql -at --username=freecodecamp --dbname=salon -c"
# TABLE_RESULT=$($PSQL "select * from services;")
# echo $TABLE_RESULT | while IFS="|" read SERVICE_ID NAME
# do
#   echo "$NAME is $SERVICE_ID"
# done


# # echo $TABLE_RESULT

PSQL="psql -t -A --username=freecodecamp --dbname=salon -c"

SHOW_SERVICES() {
  echo "$($PSQL "select trim(name), service_id from services;")" | while IFS="|" read NAME SERVICE_ID
  do
    echo "$SERVICE_ID) $NAME"
  done
  echo "Please pick a service number:"
  read SERVICE_ID_SELECTED
}

CHECK_SERVICE_EXISTS=""

while [[ $CHECK_SERVICE_EXISTS == "" ]]
do
  SHOW_SERVICES
  CHECK_SERVICE_EXISTS=$($PSQL "select * from services where service_id = $SERVICE_ID_SELECTED")
done
echo "Please enter a phone number:"
read CUSTOMER_PHONE
PHONE_RESULT=$($PSQL "select name from customers where phone = '$CUSTOMER_PHONE'")
if [[ -z $PHONE_RESULT ]]
then
  echo "Please enter your name:"
  read CUSTOMER_NAME
  NAME_RESULT=$($PSQL "insert into customers(phone, name) values('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
fi
CUSTOMER_ID=$($PSQL "select customer_id from customers where phone = '$CUSTOMER_PHONE'")
CUSTOMER_NAME=$($PSQL "select name from customers where phone = '$CUSTOMER_PHONE'")
echo "Please pick a time:"
read SERVICE_TIME

APPOINTMENT_RESULT=$($PSQL "insert into appointments(customer_id, service_id, time) values($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
SERVICE_NAME=$($PSQL "select name from services where service_id = $SERVICE_ID_SELECTED")
echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
