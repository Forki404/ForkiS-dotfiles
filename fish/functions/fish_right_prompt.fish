function fish_right_prompt
        set_color red
    if not set -q CMD_DURATION
        return
    end

    set -l total_seconds (math "floor($CMD_DURATION / 1000)")

    set -l hours (math "floor($total_seconds / 3600)")
    set -l minutes (math "floor(($total_seconds % 3600) / 60)")
    set -l seconds (math "$total_seconds % 60")

    if test $hours -gt 0
        printf '%dh %02dm %02ds' $hours $minutes $seconds
    else if test $minutes -gt 0
        printf '%dm %02ds' $minutes $seconds
    else
        printf '%ds' $seconds
    end
end

