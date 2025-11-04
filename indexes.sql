CREATE INDEX idx_libraryitem_status ON LibraryItem(status); -- better to use bitmap but mysql doesn't support
CREATE INDEX idx_libraryitem_title ON LibraryItem(title); -- if we have more than one copy of the items


CREATE INDEX idx_operations_user_id ON Operations(user_id);
CREATE INDEX idx_operations_item_id ON Operations(item_id);
CREATE INDEX idx_operations_return_date ON Operations(return_date);


CREATE INDEX idx_user_name ON User(name);
