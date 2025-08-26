<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guía Interactiva del Curso de Automatización con Make.com</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
    <!-- Chosen Palette: Warm Neutrals -->
    <!-- Application Structure Plan: The application is structured as an interactive "learning journey" or roadmap. A central, vertical timeline visually represents the 7 modules. Clicking on a module dynamically displays its detailed content (objective, topics, practice) in a separate panel. This avoids overwhelming the user with information and creates an engaging, exploratory experience. A final section visually deconstructs the final project, linking its components back to the modules learned. This structure was chosen to transform a static syllabus into a dynamic and intuitive guide that highlights progression and the practical value of the course. -->
    <!-- Visualization & Content Choices: Report Info: Course Syllabus -> Goal: Organize & Show Progression -> Viz/Presentation Method: Interactive vertical timeline built with HTML/CSS (Flexbox, Borders) -> Interaction: Click on a module to update a details panel via JavaScript. Report Info: Final Project Breakdown -> Goal: Show Relationships -> Viz/Presentation Method: Flowchart diagram built with HTML/CSS (Grid, Flexbox) -> Interaction: Hovering over a component highlights the relevant module. Justification: These methods are highly visual, interactive, and effectively communicate the course structure and value without needing complex charting libraries, as the source material is procedural, not quantitative. -->
    <!-- CONFIRMATION: NO SVG graphics used. NO Mermaid JS used. -->
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #F5F5F4; /* stone-100 */
            color: #292524; /* stone-800 */
        }
        .timeline-item::before {
            content: '';
            position: absolute;
            left: 19px;
            top: 0;
            bottom: 0;
            width: 2px;
            background-color: #D6D3D1; /* stone-300 */
        }
        .timeline-item:first-child::before {
            top: 20px;
        }
        .timeline-item:last-child::before {
            bottom: calc(100% - 20px);
        }
        .timeline-dot {
            position: absolute;
            left: 10px;
            top: 10px;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            border: 3px solid #F5F5F4;
            background-color: #A8A29E; /* stone-400 */
            transition: all 0.3s ease;
            z-index: 10;
        }
        .timeline-item.active .timeline-dot {
            background-color: #F97316; /* orange-500 */
            transform: scale(1.2);
        }
        .timeline-item.active .module-card {
            border-color: #F97316;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
        }
        .project-diagram-arrow {
            position: relative;
            width: 100%;
            height: 2px;
            background-color: #A8A29E;
        }
        .project-diagram-arrow::after {
            content: '▶';
            position: absolute;
            right: -8px;
            top: 50%;
            transform: translateY(-50%);
            color: #A8A29E;
            font-size: 16px;
        }
    </style>
</head>
<body class="antialiased">

    <div class="container mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <header class="text-center mb-12">
            <h1 class="text-4xl md:text-5xl font-bold text-stone-900">Automatización Básica con Make.com</h1>
            <p class="mt-4 text-lg text-stone-600 max-w-3xl mx-auto">Una guía interactiva del curso. Explora el viaje desde los fundamentos hasta la creación de tu primer sistema automatizado.</p>
        </header>

        <main class="grid grid-cols-1 lg:grid-cols-3 gap-8 lg:gap-12">
            
            <aside id="timeline-container" class="lg:col-span-1">
                <h2 class="text-2xl font-bold mb-6 text-stone-800">Ruta de Aprendizaje</h2>
                <div class="relative">
                </div>
            </aside>

            <section id="details-panel" class="lg:col-span-2">
                <div class="sticky top-8 bg-white p-6 sm:p-8 rounded-2xl shadow-sm border border-stone-200 min-h-[60vh]">
                    <h3 id="module-title" class="text-2xl font-bold text-orange-600 mb-2"></h3>
                    <p id="module-objective" class="text-stone-600 mb-6 italic"></p>
                    
                    <h4 class="font-bold text-stone-800 mb-3">Temas a Cubrir:</h4>
                    <ul id="module-topics" class="list-none space-y-2 mb-6">
                    </ul>

                    <h4 class="font-bold text-stone-800 mb-3">Ejercicio Práctico:</h4>
                    <div id="module-practice" class="bg-stone-50 border-l-4 border-orange-500 p-4 rounded-r-lg text-stone-700">
                    </div>
                </div>
            </section>

        </main>
        
        <section id="final-project" class="mt-20 pt-12 border-t border-stone-300">
            <div class="text-center mb-12">
                <h2 class="text-3xl md:text-4xl font-bold text-stone-900">Proyecto Final: Tu Mini-CRM de Leads</h2>
                <p class="mt-4 text-lg text-stone-600 max-w-3xl mx-auto">Al final del curso, integrarás todo lo aprendido para construir un sistema automatizado que captura, clasifica y notifica sobre nuevos clientes potenciales. Así es como funciona:</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4 items-center text-center">
                <div class="project-step p-4 bg-white rounded-lg shadow-sm border border-stone-200" data-module="5">
                    <span class="text-3xl">📝</span>
                    <h5 class="font-bold mt-2">Formulario Web</h5>
                    <p class="text-sm text-stone-500">El cliente potencial introduce sus datos.</p>
                </div>

                <div class="flex items-center justify-center">
                    <div class="project-diagram-arrow w-full hidden md:block"></div>
                    <span class="text-2xl md:hidden">⬇️</span>
                </div>
                
                <div class="project-step p-4 bg-white rounded-lg shadow-sm border border-stone-200" data-module="5">
                    <span class="text-3xl">🪝</span>
                    <h5 class="font-bold mt-2">Webhook</h5>
                    <p class="text-sm text-stone-500">Captura los datos al instante.</p>
                </div>

                <div class="flex items-center justify-center">
                    <div class="project-diagram-arrow w-full hidden lg:block"></div>
                     <span class="text-2xl lg:hidden">⬇️</span>
                </div>

                <div class="project-step p-4 bg-orange-50 border-2 border-dashed border-orange-400 rounded-lg" data-module="3">
                    <img src="https://placehold.co/40x40/F97316/FFFFFF?text=M" class="mx-auto mb-2 rounded-full" alt="Make.com Logo">
                    <h5 class="font-bold mt-2">Escenario en Make</h5>
                    <p class="text-sm text-stone-500">Almacena, clasifica y decide la ruta a seguir.</p>
                </div>
                
                <div class="flex items-center justify-center lg:hidden">
                     <span class="text-2xl">⬇️</span>
                </div>

                <div class="col-span-1 md:col-span-2 lg:col-span-5 grid grid-cols-1 md:grid-cols-2 gap-4 mt-4 lg:mt-0 lg:grid-cols-5">
                    <div class="hidden lg:block lg:col-span-2"></div>
                    <div class="flex items-center justify-center transform -rotate-90 md:rotate-0">
                        <div class="project-diagram-arrow w-1/2 hidden lg:block"></div>
                    </div>
                    <div class="hidden lg:block"></div>
                     <div class="flex items-center justify-center transform -rotate-90 md:rotate-0">
                        <div class="project-diagram-arrow w-1/2 hidden lg:block"></div>
                    </div>
                </div>

                <div class="col-span-1 md:col-span-2 lg:col-span-5 grid grid-cols-1 md:grid-cols-2 gap-4 lg:grid-cols-5">
                    <div class="project-step p-4 bg-white rounded-lg shadow-sm border border-stone-200 col-span-1 md:col-start-1 lg:col-start-3" data-module="3">
                        <span class="text-3xl">✅</span>
                        <h5 class="font-bold mt-2">Lead Prioritario</h5>
                        <p class="text-sm text-stone-500">Notificación al canal #leads-importantes.</p>
                    </div>
                    <div class="hidden lg:block"></div>
                    <div class="project-step p-4 bg-white rounded-lg shadow-sm border border-stone-200" data-module="3">
                        <span class="text-3xl">☑️</span>
                        <h5 class="font-bold mt-2">Lead General</h5>
                        <p class="text-sm text-stone-500">Notificación al canal #leads-generales.</p>
                    </div>
                </div>
            </div>
        </section>

    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const courseData = [
                {
                    id: 1,
                    title: "Principios de la Automatización",
                    objective: "Comprender los conceptos esenciales de la automatización y familiarizarse con el entorno de trabajo de Make.",
                    topics: [
                        "¿Qué es la automatización y por qué es importante?",
                        "Introducción a Make.com: El 'Lego' de las aplicaciones.",
                        "Glosario clave: Escenario, Módulo, Trigger, Acción, etc.",
                        "Recorrido guiado por la interfaz de Make."
                    ],
                    practice: "Ejecutar tu primera automatización usando una plantilla pre-hecha."
                },
                {
                    id: 2,
                    title: "Tu Primera Creación",
                    objective: "Aprender a construir un escenario funcional desde cero, conectando aplicaciones y transfiriendo datos entre ellas.",
                    topics: [
                        "Anatomía de un Módulo: Configuración y mapeo de datos.",
                        "Diferencia clave: Triggers (disparadores) vs. Acciones.",
                        "El ciclo de vida de un escenario: Ejecución, historial y logs.",
                    ],
                    practice: "Crear un notificador que avise en Telegram/Slack sobre nuevos videos de un canal de YouTube."
                },
                {
                    id: 3,
                    title: "Tomando Decisiones",
                    objective: "Dotar a tus automatizaciones de inteligencia para que puedan tomar decisiones y seguir diferentes caminos.",
                    topics: [
                        "El Módulo Router: Cómo crear múltiples rutas en un flujo.",
                        "Filtros: Establecer condiciones para que un escenario continúe.",
                        "Uso de operadores lógicos (texto, numéricos, fechas)."
                    ],
                    practice: "Mejorar el escenario anterior para que clasifique los videos por palabras clave en su título."
                },
                {
                    id: 4,
                    title: "Trabajando con Listas",
                    objective: "Dominar el manejo de conjuntos de datos (arrays), una de las tareas más comunes en la automatización.",
                    topics: [
                        "¿Qué es un Array? Entendiendo las listas de datos.",
                        "El Módulo Iterator: Cómo procesar cada elemento de una lista.",
                        "El Módulo Array Aggregator: Cómo agrupar resultados."
                    ],
                    practice: "Crear un resumen semanal por email con los últimos artículos de un blog."
                },
                {
                    id: 5,
                    title: "Comunicación en Tiempo Real",
                    objective: "Pasar de automatizaciones programadas a flujos de trabajo que se ejecutan de forma instantánea.",
                    topics: [
                        "¿Qué es un Webhook y por qué es tan potente?",
                        "El Módulo Webhook de Make para recibir datos al instante.",
                        "Cómo configurar un webhook en una aplicación externa."
                    ],
                    practice: "Capturar la información de un formulario online y guardarla en Google Sheets en tiempo real."
                },
                {
                    id: 6,
                    title: "La Navaja Suiza (APIs)",
                    objective: "Aprender a conectar Make con cualquier servicio online que tenga una API, rompiendo los límites de las apps pre-integradas.",
                    topics: [
                        "Conceptos básicos de una API (URL, Método, Headers).",
                        "El Módulo HTTP > Make a request: El más versátil de Make.",
                        "Cómo leer la documentación de una API."
                    ],
                    practice: "Conectarse a una API pública (ej: del clima) y mostrar los datos."
                },
                {
                    id: 7,
                    title: "Proyecto Final",
                    objective: "Integrar todos los conocimientos del curso para construir un sistema automatizado completo y funcional.",
                    topics: [
                        "Planificación y arquitectura de una solución.",
                        "Mejores prácticas para mantener escenarios limpios.",
                        "Construcción Guiada del Mini-CRM de Leads."
                    ],
                    practice: "Unir Webhooks, Routers y notificaciones para crear un sistema de gestión de clientes potenciales."
                }
            ];

            const timelineContainer = document.querySelector('#timeline-container > div');
            const moduleTitleEl = document.getElementById('module-title');
            const moduleObjectiveEl = document.getElementById('module-objective');
            const moduleTopicsEl = document.getElementById('module-topics');
            const modulePracticeEl = document.getElementById('module-practice');

            function displayModuleDetails(moduleId) {
                const moduleData = courseData.find(m => m.id === moduleId);
                if (!moduleData) return;

                moduleTitleEl.textContent = `Módulo ${moduleData.id}: ${moduleData.title}`;
                moduleObjectiveEl.textContent = moduleData.objective;
                
                moduleTopicsEl.innerHTML = moduleData.topics.map(topic => 
                    `<li class="flex items-start"><span class="text-orange-500 mr-3 mt-1">◆</span><span>${topic}</span></li>`
                ).join('');

                modulePracticeEl.innerHTML = `<p>${moduleData.practice}</p>`;

                document.querySelectorAll('.timeline-item').forEach(item => {
                    item.classList.toggle('active', parseInt(item.dataset.id) === moduleId);
                });
            }

            courseData.forEach(module => {
                const item = document.createElement('div');
                item.className = 'timeline-item relative pl-12 pb-8';
                item.dataset.id = module.id;
                
                item.innerHTML = `
                    <div class="timeline-dot"></div>
                    <div class="module-card cursor-pointer bg-white p-4 rounded-lg border-2 border-transparent transition-all duration-300 hover:border-orange-400">
                        <p class="font-bold text-stone-800">Módulo ${module.id}</p>
                        <p class="text-sm text-stone-600">${module.title}</p>
                    </div>
                `;
                
                item.addEventListener('click', () => displayModuleDetails(module.id));
                timelineContainer.appendChild(item);
            });
            
            displayModuleDetails(1);

            const projectSteps = document.querySelectorAll('.project-step');
            projectSteps.forEach(step => {
                step.addEventListener('mouseover', () => {
                    const moduleId = step.dataset.module;
                    if (moduleId) {
                        document.querySelectorAll('.timeline-item').forEach(item => {
                            if (item.dataset.id === moduleId) {
                                item.querySelector('.module-card').classList.add('bg-orange-100');
                            }
                        });
                    }
                });
                step.addEventListener('mouseout', () => {
                    document.querySelectorAll('.module-card').forEach(card => {
                        card.classList.remove('bg-orange-100');
                    });
                });
            });

        });
    </script>
</body>
</html>
