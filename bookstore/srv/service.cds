using {tutorial.db as db} from '../db/schema';

service BookstoreService {
    entity Bookstore as projection on db.Books;
}