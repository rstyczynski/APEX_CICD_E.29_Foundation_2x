alter table e29_greeting_details
    add constraint e29_details_history_fk
        foreign key ( greeting_id )
            references greeting_history ( greeting_id )
        enable;


-- sqlcl_snapshot {"hash":"f7414cea9dc7bc90baec1215101bc824c6c17717","type":"REF_CONSTRAINT","name":"E29_DETAILS_HISTORY_FK","schemaName":"E29_AUTHOR","sxml":""}