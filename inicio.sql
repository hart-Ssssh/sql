set sql_mode = 'no_auto_value_on_zero';
start transaction;
set time_zone = '+00:00';

create database if not exists db_predio
character set utf8mb4 collate utf8mb4_general_ci;
use db_predio;

create table tb_andar (
    andar_id int auto_increment not null,
    andar_num int(2) not null,
    andar_apartamentos int(2) not null,
    andar_cor enum('Laranja', 'Verde', 'Roxo', 'Rosa', 'Azul', 'Vermelho', 'Amarelo') not null,
    primary key (andar_id)
) character set utf8mb4 collate utf8mb4_general_ci;

create table tb_apartamento (
    apartamento_id int auto_increment not null,
    apartamento_num int(3) not null,
    apartamento_status enum('Para Venda', 'Para Alugar', 'Vendido', 'Alugado', 'Em Negociação') default 'Para Venda' not null,
    apartamento_tamanho_m2 int(3) not null,
    apartamento_andar int(11) not null,
    primary key (apartamento_id)
) character set utf8mb4 collate utf8mb4_general_ci;

commit;