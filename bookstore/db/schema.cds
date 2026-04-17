using { cuid,managed } from '@sap/cds/common';
namespace tutorial.db;
entity Books : cuid,managed {
    Title : String;
    Author: Association to Authors;
   Chaptersid : Association to Chapters;
}

entity Authors : cuid,managed {
    name : String;
    books: Association to many Books 
                on books.Author = $self;
}

entity Chapters : cuid,managed {
        Chaptersid : Association to many Books 
                   on Chaptersid.Chaptersid = $self; 
        number   : Integer;

}
    
