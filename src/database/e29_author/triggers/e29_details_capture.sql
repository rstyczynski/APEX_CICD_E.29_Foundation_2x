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


-- sqlcl_snapshot {"hash":"9c9895f5e0fdeda8020b3bf1581f42d3b558efa5","type":"TRIGGER","name":"E29_DETAILS_CAPTURE","schemaName":"E29_AUTHOR","sxml":""}