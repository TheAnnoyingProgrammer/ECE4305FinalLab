# 2026-12-02T01:00:20.112981300
import vitis

client = vitis.create_client()
client.set_workspace(path="Final_Project_Go_Crazy")

platform = client.create_platform_component(name = "Final_Firmwere",hw_design = "$COMPONENT_LOCATION/../hardwere_v1.xsa",os = "standalone",cpu = "microblaze_I",domain_name = "standalone_microblaze_I",compiler = "gcc")

platform = client.get_component(name="Final_Firmwere")
status = platform.build()

comp = client.create_app_component(name="Final_Project",platform = "$COMPONENT_LOCATION/../Final_Firmwere/export/Final_Firmwere/Final_Firmwere.xpfm",domain = "standalone_microblaze_I")

comp = client.get_component(name="Final_Project")
status = comp.import_files(from_loc="", files=["C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\adsr_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\adsr_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\chu_init.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\chu_init.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\chu_io_map.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\chu_io_rw.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\ddfs_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\ddfs_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\gpio_cores.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\gpio_cores.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\i2c_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\i2c_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\ps2_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\ps2_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\spi_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\spi_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\sseg_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\sseg_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\timer_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\timer_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\uart_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\uart_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\vga_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\vga_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\xadc_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\M15 to M18 - Complete System\Drivers\xadc_core.h", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\Files\dial_core.cpp", "C:\Users\mahaq\Desktop\012_Vitus_Compliance\Final_Project_Go_Crazy\Files\dial_core.h"], is_skip_copy_sources = False)

status = platform.build()

comp = client.get_component(name="Final_Project")
comp.build()

status = platform.build()

comp.build()

comp = client.create_app_component(name="Final_Project_Fr",platform = "$COMPONENT_LOCATION/../Final_Firmwere/export/Final_Firmwere/Final_Firmwere.xpfm",domain = "standalone_microblaze_I")

status = platform.build()

comp = client.get_component(name="Final_Project_Fr")
comp.build()

comp = client.get_component(name="Final_Project_Fr")
status = comp.import_files(from_loc="$COMPONENT_LOCATION/../M15 to M18 - Complete System/Drivers", files=["adsr_core.cpp", "adsr_core.h", "chu_init.cpp", "chu_init.h", "chu_io_map.h", "chu_io_rw.h", "ddfs_core.cpp", "ddfs_core.h", "gpio_cores.cpp", "gpio_cores.h", "i2c_core.cpp", "i2c_core.h", "ps2_core.cpp", "ps2_core.h", "spi_core.cpp", "spi_core.h", "sseg_core.cpp", "sseg_core.h", "timer_core.cpp", "timer_core.h", "uart_core.cpp", "uart_core.h", "vga_core.cpp", "vga_core.h", "xadc_core.cpp", "xadc_core.h"], dest_dir_in_cmp = "Final_Project_Fr", is_skip_copy_sources = False)

status = comp.import_files(from_loc="$COMPONENT_LOCATION/../Files", files=["dial_core.cpp", "dial_core.h"], dest_dir_in_cmp = "src", is_skip_copy_sources = False)

status = platform.build()

comp = client.get_component(name="Final_Project_Fr")
comp.build()

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../hardwere_v2.xsa")

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../hardwere_v3.xsa")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

