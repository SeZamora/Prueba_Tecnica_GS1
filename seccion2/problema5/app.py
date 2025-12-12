registros = [
    {'id': 1, 'fecha': '2024-01-01', 'salario': 1000},
    {'id': 1, 'fecha': '2024-02-01', 'salario': 1500}, 
    {'id': 2, 'fecha': '2024-01-01', 'salario': 2000}, 
    {'id': 2, 'fecha': '2024-03-01', 'salario': None},
    {'id': 1, 'fecha': '2024-03-01', 'salario': None}  
]

def forward_fill_gs1(datos):
    datos.sort(key=lambda x: (x['id'], x['fecha']))
    ultimo_salario = None
    ultimo_id_visto = None

    for fila in datos:
        if fila['id'] != ultimo_id_visto:
            ultimo_salario = None     
            ultimo_id_visto = fila['id'] 

        if fila['salario'] is not None:
            ultimo_salario = fila['salario']
        else:
            fila['salario'] = ultimo_salario
            
    return datos

resultados = forward_fill_gs1(registros)

print(f"{'ID':<3} | {'FECHA':<12} | {'SALARIO'}")
print("-" * 30)
for r in resultados:
    print(f"{r['id']:<3} | {r['fecha']}   | {r['salario']}")