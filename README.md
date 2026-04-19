
Patient 3: “Listan som inte sparar”

# Kodkliniken - Jaime Lavalle

## Patient jag ansvarade för
Patient 3: “Listan som inte sparar”

## Symptom
- Vad fungerade inte när du fick koden?
- ”Toggle-raderna har kompileringsfel. Listan visas men går inte att redigera.”

## Diagnos
- Vilket arkitektoniskt fel orsakade problemet?
- Används @Bindable var viewModel: TaskViewModel
- ForEach($viewModel.tasks) ger bindningar till varje element i arrayen.
- När man skriver task.isDone får man en read-only kopia, och Toggle kan inte skriva tillbaka till den.


## Behandling
- Exakt vad ändrade du för att lösa det?
- { $task in ... } skapar en bindbar version av varje Task, $task är en Binding<Task>.
- $task.isDone ger då en Binding<Bool> som Toggle kan skriva till.

## Verifiering
- Appen kompilerar.

## Lärdomar
 
Svar:
- ForEach(viewModel.tasks) ger dig kopior av varje Task (value type = struct).
- När man skriver task.isDone får man en read-only kopia, och Toggle kan inte skriva tillbaka till den.
- Toggle kräver en Binding<Bool> detta betyder att formular komponent kan lasa och skriva
- Utan $ → man får en kopia (kan inte ändras)
- Med $ → man får en Binding (kan läsa + skrivas)
