-- liquibase formatted sql
-- changeset E29_AUTHOR:1796686694004 stripComments:false  logicalFilePath:e29-foundation-v2/e29_author/triggers/e29_details_capture.sql
-- sqlcl_snapshot src/database/e29_author/triggers/e29_details_capture.sql:null:86246e5ea1a3b8978ee204ce39412b6715e36434:create

create or replace editionable trigger e29_details_capture after
    insert on greeting_history
    for each row
begin
    insert into e29_greeting_details (
        greeting_id,
        template_name,
        parameters_json,
        greeting_text
    ) values ( :new.greeting_id,
               'literal',
               json_object(
                   'message' value :new.greeting_text
               returning clob),
               :new.greeting_text );

end;
/

alter trigger e29_details_capture enable;

