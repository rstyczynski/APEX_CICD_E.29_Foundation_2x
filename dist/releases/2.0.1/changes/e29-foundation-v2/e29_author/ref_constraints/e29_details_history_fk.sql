-- liquibase formatted sql
-- changeset E29_AUTHOR:1796686693925 stripComments:false  logicalFilePath:e29-foundation-v2/e29_author/ref_constraints/e29_details_history_fk.sql
-- sqlcl_snapshot src/database/e29_author/ref_constraints/e29_details_history_fk.sql:null:f7414cea9dc7bc90baec1215101bc824c6c17717:create

alter table e29_greeting_details
    add constraint e29_details_history_fk
        foreign key ( greeting_id )
            references greeting_history ( greeting_id )
        enable;

