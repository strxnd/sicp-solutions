The my-if procedure would evaluate all the arguments, including the third one which calls sqrt-iter. This leads to the sqrt-iter procedure being recursively ran.
