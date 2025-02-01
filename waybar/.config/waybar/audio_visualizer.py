#!/home/msf/project/python/python/bin/python
import json
import sys
import math
import pulsectl
from time import sleep

def get_audio_peak():
    with pulsectl.Pulse('peak-detector') as pulse:
        sink_inputs = pulse.sink_input_list()
        source_outputs = pulse.source_output_list()
        peaks = []
        
        # 获取所有输入/输出的峰值
        for item in sink_inputs + source_outputs:
            if hasattr(item, 'peak'):
                peaks.extend(item.peak)
        
        # 计算平均峰值
        return sum(peaks)/len(peaks) * 2 if peaks else 0

def visualize(peak, width=20):
    bars = '▁▂▃▄▅▆▇█'
    peak = min(max(peak, 0), 1)
    bar_count = math.ceil(peak * width)
    return ''.join([bars[-1] for _ in range(bar_count)]).ljust(width, ' ')

if __name__ == '__main__':
    try:
        while True:
            peak = get_audio_peak()
            width = 40  # 基础宽度，Waybar会自动调整
            print(json.dumps({
                "text": visualize(peak, width),
                "tooltip": f"Audio Level: {peak*100:.1f}%"
            }))
            sys.stdout.flush()
            sleep(0.1)
    except Exception as e:
        print(json.dumps({"text": "⚠ Error", "tooltip": str(e)}))
        sys.exit(1)
