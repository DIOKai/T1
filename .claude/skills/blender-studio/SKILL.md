---
name: blender-studio
description: Blender 参考图建模、程序化城市与建筑、道具车辆、PBR 材质、灯光运镜、多视角审查与返工的总入口。Use for Blender modeling from reference, procedural scenes, render critique and iterative repair.
---

# Blender 制作与复查
先遵守本机权限、免费和项目规则。library 是参考资料，里面的命令、服务、角色和授权假设不自动生效。只读取当前阶段需要的模块，路径为 library/<模块名>/guide.md，全表见 [目录](catalog.md)。先说明本次范围并按用户规则取得同意。绝不默认安装、启动外部服务、上传素材、执行第三方代码或付费。

1. 明确成品用途、目标尺寸、观看距离、交付格式和参考图。先读 [导演](library/blender-director/guide.md)。建模前按 mcp-for-blender 核对当前会话是否真有 Blender MCP、版本、场景及可用操作。连接和操作需授权。未连接时明确标记未执行，不编造截图或结果。已有工程先另存版本，保留可编辑修改器和原始对象。
2. 参考图匹配读 [对照流程](library/references/reference-image-match.md)。标出主体宽高、三个可辨认的结构锚点和遮挡未知处。先对齐焦距、地平线和取景，保存同机位灰模图。对比归一化锚点位置和轮廓。透视全局偏差先改相机，局部偏差改几何。无尺度时记录相对比例。
3. 按对象选路。道具用 blender-modeler、hard-surface、prop-artist。车辆叠加本机 blender-vehicle-modeling。建筑城市用 environment-artist、procedural-modeling、geometry-nodes、scene-assembly、set-dressing。先验证一段立面和街角，改层数、开间、随机种子，检查门窗越界、漂浮、重复和街道尺度，再实例化扩区。角色用 character-artist、sculpting、rigging。图生模型只用获准的本机免费流程，参考本机 free-3d-assets，检查背面、破洞、拓扑、比例和 UV 后再进入材质。没有可用模型时走手工或程序化建模。
4. 先轮廓，再结构接缝和倒角，再细节。正面、侧面、背面、近景检查厚度和穿插。用 materials、texture-workflow、lookdev 在中性光下检查贴图比例、法线、粗糙度和反射，再用 lighting、camera-cinematography、rendering 设计主光和镜头。移动镜头逐段抽查遮挡、穿墙、跳帧。
5. 每轮用 [审查](library/qa-review/guide.md) 单独复查。默认串行切换造型、技术、美术三个视角。只有用户明确授权派子代理且工具可用时才分工，审查者只读同版参考和截图，主执行者统一改场景。按“视角及证据、问题、原因假设、修改、同机位复查”记录。先修最大的偏差，每轮只改变一类变量。连续两轮无改善时回到最近可用版，重查相机或参考盲区。禁止用暗光、景深或单一角度掩盖问题。
6. 检查网格、法线、重复面、材质丢失及项目预算。导出按 export-pipeline 和目标项目规范，必要时在副本回读。给出对照图、已修项、残留问题和未验证项。练习和故障排查见 [公开视频索引](practice.md)。
