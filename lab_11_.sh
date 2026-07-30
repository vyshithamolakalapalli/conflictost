#!/bin/bash

# Input
echo "Enter number of memory blocks:"
read m

echo "Enter sizes of memory blocks:"
read -a block

echo "Enter number of processes:"
read n

echo "Enter sizes of processes:"
read -a process


# -------- First Fit --------
first_fit() {
    blocks=("${block[@]}")
    allocation=()

    for ((i=0; i<n; i++)); do
        allocation[$i]=-1
        for ((j=0; j<m; j++)); do
            if [ ${blocks[$j]} -ge ${process[$i]} ]; then
                allocation[$i]=$j
                blocks[$j]=$((blocks[$j] - process[$i]))
                break
            fi
        done
    done

    echo -e "\nFirst Fit Allocation:"
    echo -e "Process\tSize\tBlock"
    for ((i=0; i<n; i++)); do
        if [ ${allocation[$i]} -ne -1 ]; then
            echo -e "$((i+1))\t${process[$i]}\t$((allocation[$i]+1))"
        else
            echo -e "$((i+1))\t${process[$i]}\tNot Allocated"
        fi
    done
}


# -------- Best Fit --------
best_fit() {
    blocks=("${block[@]}")
    allocation=()

    for ((i=0; i<n; i++)); do
        allocation[$i]=-1
        best=-1

        for ((j=0; j<m; j++)); do
            if [ ${blocks[$j]} -ge ${process[$i]} ]; then
                if [ $best -eq -1 ] || [ ${blocks[$j]} -lt ${blocks[$best]} ]; then
                    best=$j
                fi
            fi
        done

        if [ $best -ne -1 ]; then
            allocation[$i]=$best
            blocks[$best]=$((blocks[$best] - process[$i]))
        fi
    done

    echo -e "\nBest Fit Allocation:"
    echo -e "Process\tSize\tBlock"
    for ((i=0; i<n; i++)); do
        if [ ${allocation[$i]} -ne -1 ]; then
            echo -e "$((i+1))\t${process[$i]}\t$((allocation[$i]+1))"
        else
            echo -e "$((i+1))\t${process[$i]}\tNot Allocated"
        fi
    done
}


# -------- Worst Fit --------
worst_fit() {
    blocks=("${block[@]}")
    allocation=()

    for ((i=0; i<n; i++)); do
        allocation[$i]=-1
        worst=-1

        for ((j=0; j<m; j++)); do
            if [ ${blocks[$j]} -ge ${process[$i]} ]; then
                if [ $worst -eq -1 ] || [ ${blocks[$j]} -gt ${blocks[$worst]} ]; then
                    worst=$j
                fi
            fi
        done

        if [ $worst -ne -1 ]; then
            allocation[$i]=$worst
            blocks[$worst]=$((blocks[$worst] - process[$i]))
        fi
    done

    echo -e "\nWorst Fit Allocation:"
    echo -e "Process\tSize\tBlock"
    for ((i=0; i<n; i++)); do
        if [ ${allocation[$i]} -ne -1 ]; then
            echo -e "$((i+1))\t${process[$i]}\t$((allocation[$i]+1))"
        else
            echo -e "$((i+1))\t${process[$i]}\tNot Allocated"
        fi
    done
}


# Call functions
first_fit
best_fit
worst_fit