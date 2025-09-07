/**********************************************************************/
/*   ____  ____                                                       */
/*  /   /\/   /                                                       */
/* /___/  \  /                                                        */
/* \   \   \/                                                       */
/*  \   \        Copyright (c) 2003-2009 Xilinx, Inc.                */
/*  /   /          All Right Reserved.                                 */
/* /---/   /\                                                         */
/* \   \  /  \                                                      */
/*  \___\/\___\                                                    */
/***********************************************************************/

#include "xsi.h"

struct XSI_INFO xsi_info;



int main(int argc, char **argv)
{
    xsi_init_design(argc, argv);
    xsi_register_info(&xsi_info);

    xsi_register_min_prec_unit(-12);
    work_m_06236122379328669440_0317981886_init();
    work_m_06236122379328669440_3339828086_init();
    work_m_06236122379328669440_1855491313_init();
    work_m_06236122379328669440_2305115816_init();
    work_m_10090644888519745215_3250226253_init();
    work_m_15960332961655797441_1985558087_init();
    work_m_16541823861846354283_2073120511_init();


    xsi_register_tops("work_m_15960332961655797441_1985558087");
    xsi_register_tops("work_m_16541823861846354283_2073120511");


    return xsi_run_simulation(argc, argv);

}
