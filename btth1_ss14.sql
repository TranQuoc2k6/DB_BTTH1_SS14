create database bank;
use bank;

create table accounts(
	id int primary key auto_increment,
    name varchar(50) not null,
    balance int
);

start transaction;
insert into accounts(name, balance)
values
	('Lê Văn C', 500),
    ('Trần Thị D', 300);
rollback;
    
select * from accounts;

drop procedure if exists sp_send_money;
-- Tạo thủ tục chuyển tiền 
delimiter //
create procedure sp_send_money (
	in send_id int,
    in receiver_id int,
    in amount int
)
begin
	declare balance_sender int default 0;
	start transaction;
    update accounts set balance = balance - amount where id = send_id;
    update accounts set balance = balance + amount where id = receiver_id;
    
    select balance into balance_sender
    from accounts
    where id = send_id;
    
    if balance_sender < 0 then rollback;
    end if;
end;
// delimiter ;

call sp_send_money (3, 4, 300);
