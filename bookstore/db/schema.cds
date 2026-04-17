using { cuid,managed } from '@sap/cds/common';
namespace tutorial.db;
entity Books : cuid,managed {
    Title : String;
    Author: Association to Authors;
   Chaptersid : Association to Chapters;
   rid : Association to Remarks;
}

entity Authors : cuid,managed {
    name : String;
    books: Association to many Books 
                on books.Author = $self;
}

entity Chapters : cuid,managed {
        books : Association to many Books 
                   on books.Chaptersid = $self; 
        number   : Integer;

}

entity Remarks : cuid,managed {
    Reason : String;
    books : Composition of many Books on books.rid = $self;

}
    
