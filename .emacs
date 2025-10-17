;;; -*- lexical-binding: t -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(column-number-mode t)
 '(display-line-numbers-type 'relative)
 '(global-display-line-numbers-mode t)
 '(package-selected-packages
   '(autothemer company corfu eglot exec-path-from-shell neotree
		spacious-padding)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "Ubuntu Sans Mono" :foundry "DAMA" :slant normal :weight regular :height 241 :width normal)))))

(add-hook 'python-mode-hook 'outline-minor-mode)
(setq outline-regexp "def\\|class ")
;; ===============================
;; Configuración de paquetes
;; ===============================

;; Habilitar repositorios
(require 'package)
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))
(package-initialize)
(unless (package-installed-p 'company)
  (package-refresh-contents)
  (package-install 'company))
(add-to-list 'load-path "~/.emacs.d/site-lisp/fzf")
(require 'fzf)
 ;; AcJJtivar company-mode globalmente
(add-hook 'after-init-hook 'global-company-mode)


(tool-bar-mode -1)
(setq-default truncate-lines t)

(unless (package-installed-p 'exec-path-from-shell)
  (package-refresh-contents)
  (package-install 'exec-path-from-shell))
(require 'exec-path-from-shell)
(exec-path-from-shell-initialize)

(global-set-key (kbd ".") #'dabbrev-completion)

(defun my-dabbrev-focus-completions ()
  "Cuando se abra *Completions*, mover el foco a esa ventana."
  (let ((buf (get-buffer "*Completions*")))
    (when buf
      (select-window (get-buffer-window buf)))))

;; Hook que se activa cuando se crea la lista de completions
(add-hook 'completion-list-mode-hook
          (lambda ()
            ;; Mover el foco
            (my-dabbrev-focus-completions)))


(defun ejecutar-openx ()
  "Abrir shell *my-shell* si no existe y ejecutar openx.py."
  (interactive)
  ;; Abrir terminal si no está abierto
  
  (split-window-vertically)
  (unless (get-buffer "*my-shell*")
    (shell "*my-shell*"))
  ;; Enviar un comando al shell
  (with-current-buffer "*my-shell*"
    (goto-char (point-max)) ;; ir al final del buffer
    (insert "./venv/bin/python house.py")
    (comint-send-input))) ;; envía la línea como si presionarás Enter

;; Asignar la función a F10
(global-set-key (kbd "<f10>") #'ejecutar-openx)


(defun ejecutar-openz ()
  "Abrir shell *my-shell* si no existe y ejecutar openx.py."
  (interactive)
  ;; Abrir terminal si no está abierto
  
  (split-window-vertically)
  (unless (get-buffer "*my-shell*")
    (shell "*my-shell*"))
  ;; Enviar un comando al shell
  (with-current-buffer "*my-shell*"
    (goto-char (point-max)) ;; ir al final del buffer
    (insert "timidity house_base_instruments.mid")
    (comint-send-input))) ;; envía la línea como si presionarás Enter

;; Asignar la función a F10
(global-set-key (kbd "<f11>") #'ejecutar-openz)
(with-eval-after-load 'neotree
  (define-key neotree-mode-map (kbd "R") 'neotree-rename-node))

(defun my-buscador-minibuffer ()
  (interactive)
  (let ((input (read-from-minibuffer "Buscar: ")))
    (if (string-match-p "^[0-9]+$" input)
        (forward-line (string-to-number input))
      (message "⚠️ Entrada inválida: %s" input))))
(defun my-buscador-arriba ()
  (interactive)
  (let ((input (read-from-minibuffer "Mover hacia arriba: ")))
    (if (string-match-p "^[0-9]+$" input)
        (forward-line (- (string-to-number input)))
      (message "⚠️ Entrada inválida: %s" input))))

;; Activar company globalmente
(require 'company)
(add-hook 'after-init-hook 'global-company-mode)


(with-eval-after-load 'company
  ;; Que la barra espaciadora acepte la palabra seleccionada
  (define-key company-active-map (kbd "SPC") #'company-complete-selection)

  ;; Forzar apertura del menú de completado con la flecha ↑
  (global-set-key (kbd "/") 'company-manual-begin) ;

  ;; Si quieres que Shift+Space suba al anterior
  (define-key company-active-map (kbd "S-SPC") #'company-select-previous)
)
 
 
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(typescript-mode . ("typescript-language-server" "--stdio"))))

(setq neo-theme 'arrow)

(defun my-neotree-open-current-dir ()
  "Abre NeoTree en el directorio del buffer actual."
  (interactive)
  (let ((dir (file-name-directory (or (buffer-file-name) default-directory))))
    (neotree-dir dir)))

(global-set-key [f6] 'eglot)

;; Variable global para controlar el modo
(defvar my-toggle-var 0
  "0 = normal, 1 = navegación, 2 = visual/selección.")
;; Habilitar recentf
(require 'recentf)
(recentf-mode 1 )

;; Opcional: aumentar el número de archivos recorsdados
(setq recentf-max-saved-items  10 )

;; Guardar la lista cada vez que cierras un archivo o sales de Emacs
(add-hook 'kill-emacs-hook #'recentf-save-list)

;; Alternar entre normal y navegación con ';'
(defun my-toggle ()
  (interactive)
  (cond
   ;; Si estamos en modo visual, copiar selección y volver a navegación
   ((= my-toggle-var 5)
    (setq my-toggle-var 0))

   ((= my-toggle-var 1)
    (setq my-toggle-var 0))
   (t
    (setq my-toggle-var 1)))
   (message "my-toggle-var = %d" my-toggle-var))
  
;; Activar modo visual con SPACE (solo desde navegación)
(defun my-space-function ()
  (interactive)
  (cond
  ((= my-toggle-var 1)
      (progn
        (setq my-toggle-var 2)
        (set-mark (point)) ;; fija la marca una vez
	(activate-mark)
        (message "my-toggle-var = %d (visual mode)" my-toggle-var)))
  ((= my-toggle-var 2)
 (progn
   (indent-rigidly (region-beginning) (region-end) -4)))
   (t	
    (insert " ")))) ;; de lo contrario, espacio normal
    

;; Funciones para q y w (scroll)

(defun my-q-function ()
  (interactive)
  (cond
   ;; Si estamos en modo visual, copiar selección y volver a navegación
   ((= my-toggle-var 2)
    (when (use-region-p)
      (kill-ring-save (region-beginning) (region-end)) ; copia al portapapeles
      (deactivate-mark))                                ; desactiva selección
    (setq my-toggle-var 1)
    (message "Texto copiado, my-toggle-var = %d (navegación)" my-toggle-var))
   ;; Si estamos en modo navegación, hacer scroll
   ((= my-toggle-var 1)
    (kill-new (string-trim-right (thing-at-point 'line t)))
    (message "Línea copiada al portapapeles"))
   ((= my-toggle-var 4)
    (insert ",")
    (setq my-toggle-var 0))
    
   ((= my-toggle-var 3)
    (other-window 1))
   ;; Si estamos en modo normal, insertar 'q'
   (t
    (insert "q"))))


(defun my-punto()
  (interactive)
  (cond
   ;; Modo njavegación: pegar
   ((= my-toggle-var 1)
    (insert "."))
   (t
    (dabbrev-completion))))

(defun my-w-function ()
  (interactive)
  (cond
   ;; Modo njavegación: pegar
   ((= my-toggle-var 1)
       (let ((indent (current-indentation)))
      (newline)
      (yank)
      (indent-to (+ indent))
    (message "Texto pegado")))
  ((= my-toggle-var 4)
    (insert ";")
    (setq my-toggle-var 0))
   ;; Modo 3: hacer scroll hacia arriba
   ((= my-toggle-var 3)
    (scroll-down-command))

   ;; Otros modos: escribir "w"
   (t
    (insert "w"))))
;; Movimiento con j k l y

(defun my-next-match ()
  (interactive)
  (if (and isearch-string (not (string-empty-p isearch-string)))
      (search-forward isearch-string nil t)
    (message "No hay búsqueda activa")))

(defun my-prev-match ()
  (interactive)
  (if (and isearch-string (not (string-empty-p isearch-string)))
      (search-backward isearch-string nil t)
    (message "No hay búsqueda activa")))


(defun my-p ()
  (interactive)
  (cond
   ;; Modo 1 → como "e" en Vim (final de la palabra siguiente)
   ((= my-toggle-var 4)
    (insert "()")       ; inserta dos comillas dobles
    (backward-char))
   ((= my-toggle-var 2)
    (forward-word))
   ((= my-toggle-var 3)
    (tab-new))
   ((= my-toggle-var 1)
    (forward-word))
   ((= my-toggle-var 5)
    (insert "8"))
   ;; Otros modos → insertar "o"
   (t
    (insert "p"))))

(defun my-o ()
  (interactive)
  (cond
   ;; Modo 1 → como "b" en Vim (inicio de la palabra anterior)
    ((= my-toggle-var 3)
        (call-interactively 'fzf-recentf))
   ((= my-toggle-var 2)
    (backward-word))	
   ((= my-toggle-var 1)
    (backward-word))
   ((= my-toggle-var 5)
    (insert "7"))
   ((= my-toggle-var 4)
    (insert "{}")
    (backward-char)
        (setq my-toggle-var 0))
   ;; Otros modos → insertar "p"
   (t
    (insert "o"))))


(defun my-j ()
  (interactive)
  (cond
  
   ((= my-toggle-var 6)
    (dired-next-line 1))
   ((= my-toggle-var 5)
    (insert "2"))
   ((= my-toggle-var 1) (next-line))
   ((= my-toggle-var 2) (next-line))
   ;; Modo búsqueda (3) → siguiente coincidencia
   ((= my-toggle-var 3) (my-next-match))
   ;; Normal → escribir "j"
   (t (insert "j"))))

(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "j") #'my-j)
  (define-key dired-mode-map (kbd "k") #'my-k))
  
(defun my-k ()
  (interactive)
  (cond
  
   ((= my-toggle-var 6)
    (dired-previous-line 1))
  
   ((= my-toggle-var 4)
    (insert "''")       ; inserta dos comillas dobles
    (backward-char)
        (setq my-toggle-var 0))
   ;; Modo navegación → mover cursor hacia arriba
   ((= my-toggle-var 1) (previous-line))
   ;; Modo visual → mover cursor hacia arriba y extender selección
   ((= my-toggle-var 2) (previous-line))
   ;; Modo búsqueda (3) → coincidencia anterior
   ((= my-toggle-var 3) (my-prev-match))
   ((= my-toggle-var 5)
    (insert "3"))
   ;; Normal → escribir "k"
   (t (insert "k"))))
(defun my-y ()
  (interactive)
  (cond
   ((= my-toggle-var 4)
    (insert "@")
    (setq my-toggle-var 0))
    
   ((= my-toggle-var 6)
    (my-neotree-open-current-dir)
    (setq my-toggle-var 1))    
   ((= my-toggle-var 5)
    (insert "4"))
   ((= my-toggle-var 3 )
       (goto-char (point-min)))
    ((= my-toggle-var 1 )
           (setq my-toggle-var 5)
   (my-buscador-arriba)
              (setq my-toggle-var 1))
   (t (insert "y"))))

(defun my-l ()
  (interactive)
  (cond
   ((= my-toggle-var 1) (forward-char))
   ((= my-toggle-var 4)
    (insert "\"\"")       ; inserta dos comillas dobles
    (backward-char)
    (setq my-toggle-var 0))
   ((= my-toggle-var 5)
    (insert "9"))
   ((= my-toggle-var 3)
    (tab-close))
   ((= my-toggle-var 2) (forward-char))
   (t (insert "l"))))

(defun my-h ()
  (interactive)
  (cond
   ((= my-toggle-var 5)
    (insert "1"))
   ((= my-toggle-var 4)
    (insert "%")
    (setq my-toggle-var 0))
   ((= my-toggle-var 1) (backward-char))
   ((= my-toggle-var 2) (backward-char))
   (t (insert "h"))))

(defun my-v-function ()
  (interactive)
  (cond
   ;; Modo 3: ejecutar fzf desde ~ y volver a normal
      ((= my-toggle-var 1)
      (tab-next))
   ((= my-toggle-var 3)
    (fzf (expand-file-name "~"))   ;; aquí le decimos que empiece en ~
    (setq my-toggle-var 1)
    (message "fzf ejecutado en ~, my-toggle-var = %d (normal)" my-toggle-var))
   ;; Otros modos: insertar 'v'
   (t
    (insert "v"))))

(defun my-g-function ()
  (interactive)
  (cond
  
  ((= my-toggle-var 4)
    (dabbrev-completion))

   ;; Modo 3 → plegar todo
   ((= my-toggle-var 3)
    (if (eq major-mode 'python-mode)
        ;; Python: usar outline
        (progn
          (outline-hide-sublevels 1)   ;; pliega todo excepto nivel superior
          (message "Python: todo plegado con outline"))
      ;; Otros lenguajes: usar hs
      (progn
        (hs-hide-all)
        (message "Todo plegado con hs")))
    (setq my-toggle-var 1))

   ;; Modo 1 → mostrar bloque
   ((= my-toggle-var 1)
    (if (eq major-mode 'python-mode)
        (progn
          (outline-show-entry)
          (outline-show-children)
          (message "Python: bloque mostrado"))
      (progn
        (hs-show-block)
        (message "Bloque mostrado"))))

   ;; Modo 2 → plegar bloque actual
   ((= my-toggle-var 2)
    (if (eq major-mode 'python-mode)
        (progn
          (outline-hide-entry)
          (message "Python: bloque plegado"))
      (progn
        (hs-hide-block)
        (message "Bloque plegado con hs")))
    (setq my-toggle-var 1)
    (deactivate-mark))  ;; desactiva selección

   ;; Otros modos → insertar "g"
   (t
    (insert "g"))))

(defun quitar-dos-guiones ()
  "Quita '--' al inicio de cada línea en la región seleccionada, si existen."
  (interactive)
  (save-excursion
    (let ((inicio (region-beginning))
          (fin (region-end)))
      (goto-char inicio)
      (while (< (point) fin)
        (beginning-of-line)
        (when (looking-at "^--")
          (delete-char 2)
          (setq fin (- fin 2))) ; ajustar el fin porque quitamos texto
        (forward-line 1)))))
   

(defun my-dired-create-file ()
  "Crea un nuevo archivo en el directorio actual de Dired."
  (interactive)
  (let* ((dir (dired-current-directory))
         (filename (read-string "Nombre del nuevo archivo: "))
         (fullpath (expand-file-name filename dir)))
    (if (file-exists-p fullpath)
        (message "Ya existe el archivo: %s" filename)
      (write-region "" nil fullpath)
      (revert-buffer)
      (message "Archivo creado: %s" filename)
      (find-file fullpath))))


(defun my-dired-create-directory ()
  "Crea un nuevo directorio en el directorio actual de Dired."
  (interactive)
  (let* ((dir (dired-current-directory))
         (dirname (read-string "Nombre del nuevo directorio: "))
         (fullpath (expand-file-name dirname dir)))
    (make-directory fullpath)
    (revert-buffer)
    (message "Directorio creado: %s" dirname)))

(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "A") #'my-dired-create-directory))


(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "s") #'my-dired-create-directory)
  (define-key dired-mode-map (kbd "x") #'my-direx)
  (define-key dired-mode-map (kbd "a") #'my-a-function))

(defun my-direx ()
  "Activa el modo 6 y muestra un mensaje."
  (interactive)
  (setq my-toggle-var 6)
  (message "modo 6"))

(defun my-a-function ()
  (interactive)
  (cond
  
  ((= my-toggle-var 6)
    (my-dired-create-file))   
  ((= my-toggle-var 2)
    (quitar-dos-guiones)
 (setq my-toggle-var 0))   
   ((= my-toggle-var 4)
    (insert ":")
    (setq my-toggle-var 0))
   ((= my-toggle-var 1)
     (progn
        (if (fboundp 'undo-redo) ; si hay redo disponible
            (undo-redo)
          (message "Redo no disponible")) 
        (message "Redo")))
   (t
    (insert "a"))))
    
(defun my-d-function ()
  (interactive)
  (cond
   ;; Modo 4: insertar "=" y volver a modo 0
   ((= my-toggle-var 4)
    (insert "=")
    (setq my-toggle-var 0))

   ;; Modo navegación: deshacer último cambio
   ((= my-toggle-var 1)
    (progn
      (undo)
      (message "Undo")))
   (t
    (insert "d"))))
    
(defun my-e-function ()
  (interactive)
  (cond
   ;; Modo visual: cortar selección y cambiar a navegación
   ((= my-toggle-var 2)
    (when (use-region-p)
      (kill-region (region-beginning) (region-end)) ; corta al portapapeles
      (deactivate-mark))
    (setq my-toggle-var 1)
    (message "Texto cortado, my-toggle-var = %d (navegación)" my-toggle-var))
   ((= my-toggle-var 4)
    (insert "_")
    (setq my-toggle-var 0))

   ;; Modo navegación: borrar toda la línea
   ((= my-toggle-var 1)
    (kill-whole-line)
    (message "Línea borrada")) 
   ((= my-toggle-var 3)
    (scroll-up-command))
   ;; Modo normal: insertar 'e'
   (t
    (insert "e"))))

(defun my-backspace-function ()
  (interactive)
  (cond
   ;; Modo visual: crear nueva línea con indentación
   ((= my-toggle-var 1)
    (let ((indent (current-indentation)))
      (end-of-line)
      (newline)
      (indent-to indent)
      (message "Nueva línea creada abajo con indentación")))

   ;; Modo selección: borrar región
   ((= my-toggle-var 2)
    (when (use-region-p)
      (delete-region (region-beginning) (region-end))
      (deactivate-mark))
    (setq my-toggle-var 1)
    (message "Selección borrada, my-toggle-var = %d (navegación)" my-toggle-var))

   ;; Modo salto doble
   ((= my-toggle-var 4)
    (let ((indent (current-indentation)))
      (newline)
      (newline)
      (indent-to (+ indent))
      (forward-line -1)
      (setq my-toggle-var 0)
      (indent-to (+ indent 4))
      (message "Saltos agregados, cursor arriba y movido 4 espacios")))

   ;; Modo normal: backspace estándar
   (t
    (backward-delete-char-untabify 1))))
;; Reemplaza el comportamiento de Backspace (DEL) en todos los buffers
(global-set-key [backspace] #'my-backspace-function)
(global-set-key (kbd "DEL") #'my-backspace-function)

(defun my-r-function ()
  (interactive)
  (cond
   ;; Modo navegación: cerrar buffer como :q! en Vim
   ((= my-toggle-var 1)
    (kill-buffer (current-buffer))
    (message "Buffer cerrado"))
   
   ;; Modo visual: insertar 'r'
   ((= my-toggle-var 2)
    (insert "r"))
   ((= my-toggle-var 4)
    (insert "-")
    (setq my-toggle-var 0))

   ((= my-toggle-var 3)
    (delete-window)
    (setq my-toggle-var 1))

   ;; Modo normal: insertar 'r'
   (t
    (insert "r"))))
(defun my-s-function ()
  (interactive)
  (cond
   ;; Modo navegación: guardar buffer como :w! en Vim
   ((= my-toggle-var 1)
    (save-buffer)
    (message "Buffer guardado"))
   ((= my-toggle-var 4)
    (insert ".")
    (setq my-toggle-var 0))
   
   ;; Modo visual: insertar 's'
   ((= my-toggle-var 2)
    (insert "s"))
  
   ((= my-toggle-var 6)
    (my-dired-create-directory))
    
   ;; Modo normal: insertar 's'
   (t
    (insert "s"))))


(defun my-m-function ()
  (interactive)
  (cond
   ;; Modo navegación: buscar palabra bajo cursor
   ((= my-toggle-var 1)
    (let ((word (thing-at-point 'symbol t)))
      (setq my-toggle-var 3)
      (if word
          (progn
            (isearch-mode t)
            (isearch-yank-string word)
            (message "Buscando palabra: %s (my-toggle-var = 3)" word))
        (message "No hay palabra bajo el cursor"))))

   ;; Modo visual: buscar texto seleccionado y volver a navegación
   ((= my-toggle-var 2)
    (when (use-region-p)
      (let ((selection (buffer-substring-no-properties
                        (region-beginning) (region-end))))
        (deactivate-mark)
        (setq my-toggle-var 3)
        (isearch-mode t)
        (isearch-yank-string selection)
        (message "Buscando selección: %s (my-toggle-var = 3)" selection))))

   ;; Modo 4: insertar "!" y volver a modo 0
   ((= my-toggle-var 4)
    (insert "!")
    (setq my-toggle-var 0))

   ;; Modo 3: abrir buscador vacío
   ((= my-toggle-var 3)
    (isearch-forward)
    (message "Buscar: escriba la palabra..."))

   ;; Otros modos: insertar "m"
   (t
    (insert "m"))))

(defun agregar-dos-guiones ()
  "Agrega '--' al inicio de cada línea en la región seleccionada."
  (interactive)
  (save-excursion
    (let ((inicio (region-beginning))
          (fin (region-end)))
      (goto-char inicio)
      (while (< (point) fin)
        (beginning-of-line)
        (insert "--")
        (forward-line 1)
        ;; Ajustar el fin porque estamos agregando texto
        (setq fin (+ fin 2))))))

(defun my-t-function ()
  (interactive)
  (cond
   ;; Si estamos en modo navegación, cambiar a modo 3
   ((= my-toggle-var 1)
    (setq my-toggle-var 3)
    (message "my-toggle-var = %d (modo 3)" my-toggle-var))
   ((= my-toggle-var 4)
    (insert "-")
    (setq my-toggle-var 0))
   ((= my-toggle-var 2)
    (agregar-dos-guiones)
   (setq my-toggle-var 1))
 
   ((= my-toggle-var 3)
    (call-interactively 'fzf)
    (setq my-toggle-var 1))
 
   ;; Si estamos en otro modo, insertar 't'
   (t
    (insert "t"))))
 
(defun my-n-function ()
  (interactive)
  (cond
  ((= my-toggle-var 4)
    (insert "*")
    (setq my-toggle-var 0))
   (t
    (insert "n"))))
(defun my-u-function ()
  (interactive)
  (cond
  ((= my-toggle-var 4)
    (setq my-toggle-var 5)
    (message "modo numero"))
  ((= my-toggle-var 3)
    (when (member major-mode '(js-mode js-ts-mode))
      (hs-minor-mode 1)
      (add-to-list 'hs-special-modes-alist
                   `(,major-mode
                     "{" "}" "/[*/]" nil nil))
      (message "hs-minor-mode activado para JavaScript"))
    (setq my-toggle-var 1))
  ((= my-toggle-var 5)
    (insert "5"))
   (t
    (insert "u"))))
(defun my-i ()
  (interactive)
  (cond
  
  ((= my-toggle-var 6)
    (call-interactively 'dired))
  ((= my-toggle-var 4)
    (insert "[]")
    (backward-char))
  ((= my-toggle-var 1)
    (forward-word))
  ((= my-toggle-var 5)
    (insert "6"))
   (t
    (insert "i"))))

(defun my-tab-function ()
  (interactive)
  (cond
   ;; Si estamos en modo 1 → cambia a modo 4
    ((= my-toggle-var 2)
   (progn
   (indent-rigidly (region-beginning) (region-end) 4)))
   ((= my-toggle-var 0)
    (setq my-toggle-var 4))
   ;; En cualquier otro modo → inserta un tabulador
   (t
    (insert "\t"))))   ;; esto inserta un TAB real
(defun my-b-function ()
  (interactive)
  (cond
    ((= my-toggle-var 3)
      (goto-char (point-max)))
   ;; Si estamos en modo 1 → cambia a modo 4
    ((= my-toggle-var 1)
             (setq my-toggle-var 5)
     (my-buscador-minibuffer)
                  (setq my-toggle-var 1))
   ;; En cualquier otro modo → inserta un tabulador
      ((= my-toggle-var 5)
    (insert "0"))
   (t
    (insert "b"))))   ;; esto inserta un TAB real
(defun my-x-function ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador
   
    ((= my-toggle-var 1)
    (setq my-toggle-var 6)
    (message "my-toggle-var = %d" my-toggle-var))
   
   ((= my-toggle-var 4)
    (insert "/")
    (setq my-toggle-var 0))
   (t
    (insert "x"))))   ;; esto inserta un TAB real
(defun my-z-function ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador
   ((= my-toggle-var 4)
    (insert "<")
    (setq my-toggle-var 0))
   (t
    (insert "z"))))   ;; esto inserta un TAB real
(defun my-c-function ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador
   ((= my-toggle-var 4)
    (insert ">")
    (setq my-toggle-var 0))
   (t
    (insert "c"))))   ;; esto inserta un TAB real


;; Atajos de teclado
(global-set-key (kbd "TAB") #'my-tab-function)
(global-set-key (kbd "m") #'my-m-function)
(global-set-key (kbd "c") #'my-c-function)
(global-set-key (kbd "z") #'my-z-function)
(global-set-key (kbd "x") #'my-x-function)
(global-set-key (kbd "b") #'my-b-function)
(global-set-key (kbd "u") #'my-u-function)
(global-set-key (kbd "t") #'my-t-function)
(global-set-key (kbd "s") #'my-s-function)
(global-set-key (kbd "r") #'my-r-function)
(global-set-key (kbd "e") #'my-e-function)
(global-set-key (kbd "a") #'my-a-function)
(global-set-key (kbd "d") #'my-d-function)
(global-set-key (kbd "n") #'my-n-function)
(global-set-key (kbd ";") #'my-toggle)
(global-set-key (kbd ".") #'my-punto)
(global-set-key (kbd "q") #'my-q-function)
(global-set-key (kbd "w") #'my-w-function)

(global-set-key (kbd "j") #'my-j)
(global-set-key (kbd "i") #'my-i)
(global-set-key (kbd "y") #'my-y)
(global-set-key (kbd "p") #'my-p)
(global-set-key (kbd "o") #'my-o)
(global-set-key (kbd "k") #'my-k)

(global-set-key (kbd "l") #'my-l)
(global-set-key (kbd "h") #'my-h)
(global-set-key (kbd "SPC") #'my-space-function)
(global-set-key (kbd "g") #'my-g-function)
(global-set-key (kbd "v") #'my-v-function)

