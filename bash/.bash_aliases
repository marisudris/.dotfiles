################################################################
# GENERAL ALIASES, inspired and shamelessly copied from Dxbash #
################################################################

# To temporarily bypass an alias, precede a command with a \

# Add an "alert" alias for long running commands.
# Use like so: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Show help for .bashrc file (execute the script, pipe through pager)
help() { bash "$HOME/.bashrc_help" "$@" 2>/dev/null | less -RFX; }

# Alias to show the date
alias da='date "+%Y-%m-%d %A %T %Z"'

# Aliases to modified commands
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -iv'
alias delete='rm -rfi'
alias mkdir='mkdir -p'
alias ps='ps auxf'
alias ping='ping -c 5'
alias c='clear'
alias apt='sudo apt-get'
alias vim='nvim'

# Git related commands
alias g='git'
alias gs='git status'
alias gc='git commit'
alias ga='git add'
alias gd='git diff'
alias gb='git branch'
alias gl='git log --graph --decorate --oneline --all'
alias gsb='git show-branch'
alias gco='git checkout'
alias gg='git grep'
alias gk='gitk --all'
alias gr='git rebase'
alias gri='git rebase --interactive'
alias gcp='git cherry-pick'
alias grm='git rm'

# Enhanced git aliases (extending the basic ones in dxsbash)
alias gca='git commit --amend'                    # Amend previous commit
alias gcm='git commit -m'                         # Commit with message
alias gcob='git checkout -b'                      # Create and checkout branch
alias gf='git fetch'                              # Fetch from remote
alias gt='git tag'                                # List tags
alias gm='git merge'                              # Merge
alias glog='git log --oneline --decorate --graph' # Pretty git log
alias gloga='git log --oneline --decorate --graph --all' # Pretty git log (all branches)
alias gst='git stash'                             # Stash changes
alias gstp='git stash pop'                        # Pop stashed changes
alias gundo='git reset --soft HEAD~1'             # Undo last commit preserving changes

# Change directory aliases
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# cd into the previous directory
alias pd='cd "$OLDPWD"'

# Remove a directory and all files
alias rmd='rm --recursive --force --verbose'

# Alias's for multiple directory listing commands
alias la='ls -Alh'                # show hidden files
alias ls='ls -aFh --color=always' # add colors and file type extensions
alias lx='ls -lXBh'               # sort by extension
alias lk='ls -lSrh'               # sort by size
alias lc='ls -ltcrh'              # sort by change time
alias lu='ls -lturh'              # sort by access time
alias lr='ls -lRh'                # recursive ls
alias lt='ls -ltrh'               # sort by date
alias lm='ls -alh |more'          # pipe through 'more'
alias lw='ls -xAh'                # wide listing format
alias ll='ls -Fls'                # long listing format
alias labc='ls -lap'              # alphabetical sort
alias lf="ls -l | grep -v '^d'"   # files only
alias ldir="ls -l | grep '^d'"    # directories only
alias lla='ls -Al'                # List and Hidden Files
alias las='ls -A'                 # Hidden Files
alias lls='ls -l'                 # List

# SAFER chmod commands - removed dangerous recursive operations
alias ux='chmod u+x'

# Search command line history
alias h="history | grep "

# Use this for when the boss comes around to look busy
alias busy="cat /dev/urandom | hexdump -C | grep 'ca fe'"

# Search running processes
alias psgrep="ps aux | grep "
alias topcpu="/bin/ps -eo pcpu,pid,user,args | sort -k 1 -r | head -10"

# Search files in the current folder
alias f="find . | grep "

# To see if a command is aliased, a file, or a built-in command
alias checkcommand="type -t"

# Show open ports
alias openports='netstat -nape --inet'

# Show active ports
alias ports='netstat -tulanp'

# Show current network connections to the server
alias ipview="netstat -anpl | grep :80 | awk {'print \$5'} | cut -d\":\" -f1 | sort | uniq -c | sort -n | sed -e 's/^ *//' -e 's/ *\$//'"


# Alias's to show disk space and space used in a folder
alias diskspace="du -S | sort -n -r |more"
alias folders='du -h --max-depth=1'
alias folderssort='find . -maxdepth 1 -type d -print0 | xargs -0 du -sk | sort -rn'
alias tree='tree -CAhF --dirsfirst'
alias treed='tree -CAFd'
alias mountedinfo='df -hT'

# Alias's for archives
alias mktar='tar -cvf'
alias mkbz2='tar -cvjf'
alias mkgz='tar -cvzf'
alias untar='tar -xvf'
alias unbz2='tar -xvjf'
alias ungz='tar -xvzf'

# SHA1
alias sha1='openssl sha1'
alias clickpaste='sleep 3; xdotool type "$(xclip -o -selection clipboard)"'

# System information aliases
alias meminfo='free -m -l -t'                     # Detailed memory information
alias cpuinfo='lscpu'                             # CPU information
alias listening='netstat -tlnp'                   # Show only listening connections
alias fastping='ping -c 100 -s.2'                 # Quick ping for network testing

# Check if systemctl exists before creating alias
if command -v systemctl &> /dev/null; then
alias services='systemctl --type=service'     # List all services
fi

# IP and network aliases
alias myip='curl -s https://api.ipify.org && echo'  # Show public IP address
alias localip='ip -br a'                          # Simplified local IP display
alias ips="ip -c a | grep 'inet ' | awk '{print \$2}'"  # List all IPs

# Path information
alias path='echo -e ${PATH//:/\\n}'               # Show PATH entries one per line


#######################################################
# DOCKER ALIASES (only if docker is available)
#######################################################
if command -v docker &> /dev/null; then
alias dps='docker ps'                         # List running containers
alias dpsa='docker ps -a'                     # List all containers
alias di='docker images'                      # List images
alias dex='docker exec -it'                   # Execute interactive
alias drun='docker run -it'                   # Run interactive
alias dip='docker inspect -f "{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}"' # Get container IP
alias dlogs='docker logs'                     # Show container logs
alias dclean='docker system prune -a'         # Clean unused images and containers
alias dstop='docker stop $(docker ps -q)'     # Stop all running containers
alias docker-clean='docker container prune -f ; docker image prune -f ; docker network prune -f ; docker volume prune -f'
fi

################################################################
# DOCKER COMPOSE ALIASES (only if docker-compose is available) #
################################################################
if command -v docker-compose &> /dev/null; then
alias dc='docker-compose'                     # Docker compose shortcut
alias dcup='docker-compose up -d'             # Start in background
alias dcdown='docker-compose down'            # Stop and remove
alias dcdownv='docker-compose down - v'       # Stop and remove created volumes
alias dcrestart='docker-compose restart'      # Restart services
alias dclogs='docker-compose logs -f'         # Follow logs
fi

#####################################################
# KUBERNETES ALIASES (only if kubectl is available) #
#####################################################
if command -v kubectl &> /dev/null; then
alias k='kubectl'                             # Kubectl shortcut
alias kg='kubectl get'                        # Get resources
alias kgp='kubectl get pods'                  # Get pods
alias kgs='kubectl get services'              # Get services
alias kgn='kubectl get nodes'                 # Get nodes
alias kd='kubectl describe'                   # Describe resources
alias kdp='kubectl describe pod'              # Describe pod
alias kl='kubectl logs'                       # View logs
alias ke='kubectl exec -it'                   # Execute interactive
alias kaf='kubectl apply -f'                  # Apply from file
alias kdf='kubectl delete -f'                 # Delete from file
alias kctx='kubectl config use-context'       # Switch context
alias kns='kubectl config set-context --current --namespace' # Switch namespace
fi

############################################################
# NODE.JS DEVELOPMENT SHORTCUTS (only if npm is available) #
############################################################
if command -v npm &> /dev/null; then
alias ni='npm install'                        # Install dependencies
alias nid='npm install --save-dev'            # Install dev dependencies
alias nig='npm install -g'                    # Install global package
alias ns='npm start'                          # Start application
alias nt='npm test'                           # Run tests
alias nb='npm run build'                      # Build application
alias nr='npm run'                            # Run script
alias noup='npm update'                       # Update packages
fi

#########################
# DATE AND TIME ALIASES #
#########################
alias cal='cal -3'                                # Show 3 months of calendar
alias now='date +"%T"'                            # Current time
alias nowtime='date +"%T"'                        # Current time
alias nowdate='date +"%d-%m-%Y"'                  # Current date

###########################
# ADVANCED SEARCH ALIASES #
###########################
alias findtext='find . -type f -not -path "*/\.git/*" -exec grep -l' # Find files containing text
alias findf='find . -type f -not -path "*/\.git/*" -name' # Find files by name excluding .git
alias findd='find . -type d -not -path "*/\.git/*" -name' # Find directories by name excluding .git

# Weather information (if curl is available)
if command -v curl &> /dev/null; then
alias weather='curl wttr.in'                      # Full weather report
alias weather-short='curl "wttr.in?format=3"'     # Compact weather report
fi

# Clipboard operations (if xclip is available)
if command -v xclip &> /dev/null; then
alias setclip='xclip -selection c'
alias getclip='xclip -selection c -o'
alias clickpaste='sleep 3; xdotool type "$(xclip -o -selection clipboard)"'
fi

# Random utilities
alias random-string='openssl rand -base64 32'     # Generate random string

# Find the process using a specific port (renamed from 'port' to avoid conflicts)
showport() {
    if [ $# -eq 0 ]; then
        echo "Usage: showport <port_number>"
            return 1
            fi

            if ! command -v lsof &> /dev/null; then
                echo "Error: lsof not found. Please install lsof."
                    echo "Try: sudo apt install lsof  # for Debian/Ubuntu"
                    echo "     sudo pacman -S lsof  # for Arch"
                    return 1
                    fi

                    sudo lsof -i :"$1"
}

# Better alternative to 'which' command
where() {
    if [ $# -eq 0 ]; then
        echo "Usage: where <command>"
            return 1
            fi

            type -a "$1" 2>/dev/null | grep -v 'not found' | grep -v 'alias for' | head -n1
}

# Run command in background
bk() {
    if [ $# -eq 0 ]; then
        echo "Usage: bk <command> [args...]"
            return 1
            fi

            nohup "$@" >/dev/null 2>&1 &
            echo "Started '$*' in background (PID: $!)"
}

# Display a cheatsheet for a command
cheat() {
    if [ $# -eq 0 ]; then
        echo "Usage: cheat <command>"
            return 1
            fi

            if ! command -v curl &> /dev/null; then
                echo "Error: curl not found. Please install curl."
                    return 1
                    fi

                    curl "cheat.sh/$1"
}

# Countdown timer with validation
countdown() {
    local seconds="$1"

        if [ $# -eq 0 ] || ! [[ "$seconds" =~ ^[0-9]+$ ]]; then
            echo "Usage: countdown <seconds>"
                return 1
                fi

                for i in $(seq "$seconds" -1 1); do 
                    echo "$i"
                        sleep 1
                        done
                        echo "Time is up!"
}

# Simple timer
timer() {
    echo "Timer started. Press Enter to stop..."
        time read -r
}

# Look busy for the boss (alternative version)
look-busy() {
    echo "Looking busy... Press Ctrl+C to stop"
        for i in {1..100}; do 
            echo $RANDOM
                sleep .3
                done | sort
}
