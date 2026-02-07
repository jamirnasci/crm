create table if not exists cliente(
    id integer primary key autoincrement,
    nome text not null,
    email text not null unique,
    telefone text not null unique,
    endereco text not null,
    estado text not null,
    cidade text not null,
    bairro text not null,
    rua text not null,
    numero integer not null,
    descricao text,
    created_at datetime not null default current_timestamp,
    updated_at datetime not null default current_timestamp
);

create table if not exists produto(
    id integer primary key autoincrement,
    nome text not null,
    categoria text not null,
    preco real not null,
    descricao text not null,
    img text,
    created_at datetime not null default current_timestamp,
    updated_at datetime not null default current_timestamp
);

create table if not exists tarefa(
    id integer primary key autoincrement,
    titulo text not null,
    data datetime not null,
    descricao text not null,
    status text not null,
    cliente_id integer not null,
    created_at datetime not null default current_timestamp,
    updated_at datetime not null default current_timestamp,
    foreign key (cliente_id) references cliente(id)
);

create table if not exists venda(
    id integer primary key autoincrement,
    status text not null,
    metodo_pagamento text not null,
    descricao text not null,
    cliente_id integer not null,
    created_at datetime not null default current_timestamp,
    updated_at datetime not null default current_timestamp,
    foreign key (cliente_id) references cliente(id)
);

create table if not exists item_venda(
    id integer primary key autoincrement,
    preco_unitario real not null,
    quantidade integer not null,
    desconto real not null,
    subtotal real not null,
    produto_id integer not null, 
    venda_id integer not null,   
    created_at datetime not null default current_timestamp,
    updated_at datetime not null default current_timestamp,
    foreign key (produto_id) references produto(id),
    foreign key (venda_id) references venda(id)
);