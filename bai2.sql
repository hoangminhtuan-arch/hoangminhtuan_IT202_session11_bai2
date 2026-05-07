delimiter //

create procedure addinventory(in p_item_id int, in p_quantity int)
begin
    update inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id;
end //

delimiter ;

-- phan a 
-- cau lenh call tai hien loi
call addinventory(10, -500);
-- giai thich loi
-- procedure hiện tại không kiểm tra giá trị của p_quantity trước khi thực hiện phép cộng.

-- phan b sua ma nguon

-- drop procedure cu
drop procedure if exists addinventory;
-- ma nguon moi
delimiter //

create procedure addinventory(
    in p_item_id int,
    in p_quantity int
)
begin
    if p_quantity > 0 then
        update inventory
        set stock_quantity = stock_quantity + p_quantity
        where item_id = p_item_id;
    else
        signal sqlstate '45000'
        set message_text = 'quantity must be greater than 0';
    end if;
end //

delimiter ;
