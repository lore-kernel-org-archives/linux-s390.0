Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412302;
	b=5Smhf4jfrWsA0+EoREw/6Xmu3FQEbqB68xxlXtVi4AOcwI3c98D+982prpIOLIOdt6l2
	 Vu5otY8+Hdip5SDNf9mUj+qik3XANIGfKbPuDBUYx2Zw+RVRtEZCsNLyarkkZj3rZIH4I
	 52XpNs1OQA2K/CcvDnQ29VeTJe9NRit8XgpghrDIgnP5N2OsQR7dywugnVnFyfp+gSx5e
	 6aIkUyqetSCOzW9X1fZERRF9473S913eMwo/oL2QPQlhS9Y0nF5RIu/hWTuArqWX/dgLG
	 R+d5rbzgNlb8CV2ZjPUbrxFjZtDe+ccDHYJnOFhAeWCSwY6JTles/IF4IrfeuHsIGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vhd3GZ5UdVExraUWYRi8OnTfxigDEowaO6I6XzDPxhY=;
	b=QOVE9yokbPgEtGlTT1V4VwMfsDJ/k7kqh34VNvYBKG8LrjrByagWjQSD7h/eutx1KqbE
	 rdlAV61a0Xf6bOTJ5s5vLEOwde57iXqr8jyfjoXICKU9arES9eyXDgXD2gZi0AxWQGbqb
	 FmyeNMfP94/K1FHT18UIx1VB/3BuMTw0FcDLf+OxbmbetYAtu6G59MqhALpTyA+gdxRTR
	 a75LnUVj1MrlFu8pKqidCwagzHNC4VcirojhcZXFd5kRQh2TyKAMXnxLDvFrFQr+ZJ7a+
	 HBBNuqSeXAAEIeUzFGV0ZEULRz92APU1Ak6NRj0uU3xCLZD9nuaB3+YnkeLLB53Y0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gDXUFFjs;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33151606A32F
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33151606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gDXUFFjs
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UXJq3332854
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=vhd3GZ5UdVExraUWYRi8OnTfxigDEowaO6I6XzDPx
	hY=; b=gDXUFFjs0Ku8riXBBttxd1nyw5wJyylxf1rs3FuCooAN+ZQssVwQdjtl6
	TG4ATmrRv3hzUbiX4gNp0/RyBtRqpy0BfwMosSkIqtJ8M36u193eTmXTfUgU28fc
	GF0607IQHdgFbBPDaNJM5xC9xmDxf2o4BVqPeqbc6N2mf/L5EHPZyuBDo3iV2Aym
	AjnFMHNOLgBJQiKJrugEJypCjs+lFCO/NZo+5p2E9YwbUzKlIh8mAnwKgfVcHXNf
	pl+ThKeEwFaEEs5JDOiuXd/JaTJYs7JVkOwhcucOxliYnNCppjp8kPFsifqq67/W
	vv2sikxJU/tz70gpeHnDAEX8lmgBQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpsfam-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Jao63681450
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:40 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptckpy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 09:11:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG9Aim423855816
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 09:10:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24DF958064;
	Wed, 16 Dec 2026 09:11:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE5D15803F;
	Wed, 16 Dec 2026 09:11:36 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.146.170])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 09:11:36 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v3 0/1] Fix issue with sending uevent on SE associaton complete
Date: Wed, 16 Dec 2026 10:11:35 +0100
Message-ID: <20261216091136.45145-1-freude@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: tdQlsGDmjG59hmOCc7vRSpRxsH_AUUpD
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2255cd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=Nx3JNWwqNMO3gHGDJmYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX2yi1vY3tk3d6
 kZYnmd1RexXvCZrgYRTBugwIUdYld6MMLeAtk2MkQK23B4N7w17q2ByblMXFVYzvw+E5TL2qMZg
 4PhTUDsA6eCjw0qs/KIaIO2o2BcWlFU=
X-Proofpoint-ORIG-GUID: tdQlsGDmjG59hmOCc7vRSpRxsH_AUUpD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX81cY50Yzw/Sc
 cqQUXwKjSueg4ndTMd1zU3abzC5P04b1fFgJI0Sn/ntDLd2o1trNQG7+8Ul9MS0BA/ypmGl/S0V
 t36VM1IZBMZjTJi+SpOHydDp2565I0uuOGsCvNL3vtunGzcNKHD6y9YYzrEkDvPrqoeJylfmn3k
 XtDGF6DTnuvTQiArOUBYiNPFHmu1/rp4KlFz0ysdNUBHgWXJmRzUMz4GQoVg1ZgBPL6jdh6AlGj
 UbASiTKjiOfy3cv1HVXo1SAMra4e4fPLYSgd+wfOazDIkE+XlM51iiZPM5/vcWd6NJ9ZwSAygk/
 MI6ZTCLWVPl59lVmonMiWLpZy0KaJ+K1z+Pn8B2q+cZJBF+FArsh5zRAKubmLpJ63sgul6z0C6E
 0VD6sHpcd3gE5SkUR2cUlHa2ue0AKT8jZp5RCVdUE9GH7NI9qy/k0665RiRvItLM6eDFz4dSMOh
 cxTzgjJGKIRtt7GSwsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035

The sending ouf of a SE association complete uevent is done in a
function which is invoked via kernel tasklet. So in the end this is a
non-sleeping context. But the base function actually processing the
uevent is kobject_uevent_env() which may since some kernel versions
call kmalloc() and thus is not adequate for sleeping context. So the
result is:

BUG_SLEEP_IN_INVALID_CONTEXT
2026-12-14 02:43:19 kernel (3)BUG: sleeping function called from invalid context ...
2026-12-14 02:43:19 kernel (3) in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/0
2026-12-14 02:43:19 kernel (3) preempt_count: 503, expected: 0
2026-12-14 02:43:19 kernel (3) RCU nest depth: 0, expected: 0
2026-12-14 02:43:19 kernel (4) INFO: lockdep is turned off.
2026-12-14 02:43:19 kernel (3) Preemption disabled at:
2026-12-14 02:43:19 kernel (3) [<000003f56c236846>] schedule_preempt_disabled+0x36/0x50
2026-12-14 02:43:19 kernel (4) CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Tainted: ...
2026-12-14 02:43:19 kernel (4) Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE, [K]=LIVEPATCH
2026-12-14 02:43:19 kernel (4) Hardware name: IBM 9175 ME1 701 (KVM/Linux)
2026-12-14 02:43:19 kernel (4) Call Trace:
2026-12-14 02:43:19 kernel (4)  [<000003f56b00924e>] dump_stack_lvl+0xae/0x108
2026-12-14 02:43:19 kernel (4)  [<000003f56b0b6bde>] __might_resched+0x1de/0x2f0
2026-12-14 02:43:19 kernel (4)  [<000003f56b4a9062>] __kmalloc_cache_noprof+0x3d2/0x810
2026-12-14 02:43:19 kernel (4)  [<000003f56c204184>] kobject_uevent_env+0xd4/0x420
2026-12-14 02:43:19 kernel (4)  [<000003f56bea2a38>] ap_send_se_assoc_uevent+0x68/0x90
2026-12-14 02:43:19 kernel (4)  [<000003f56bea3784>] ap_sm_assoc_wait+0x144/0x220
2026-12-14 02:43:19 kernel (4)  [<000003f56bea58b2>] ap_sm_event_loop+0x32/0x50
2026-12-14 02:43:19 kernel (4)  [<000003f56bea2660>] ap_tasklet_fn+0x80/0xd0
2026-12-14 02:43:19 kernel (4)  [<000003f56b071506>] tasklet_action_common+0x356/0x530
2026-12-14 02:43:19 kernel (4)  [<000003f56b06fb36>] handle_softirqs+0x1c6/0x630
2026-12-14 02:43:19 kernel (4)  [<000003f56b070156>] __irq_exit_rcu+0x1b6/0x1f0
2026-12-14 02:43:19 kernel (4)  [<000003f56b070ee2>] irq_exit_rcu+0x22/0x50
2026-12-14 02:43:19 kernel (4)  [<000003f56c22f982>] do_ext_irq+0x102/0x3c0
2026-12-14 02:43:19 kernel (4)  [<000003f56c24766c>] ext_int_handler+0xec/0x118
2026-12-14 02:43:19 kernel (4)  [<000003f56c22ed8c>] arch_cpu_idle+0x11c/0x140
2026-12-14 02:43:19 kernel (4) ([<000003f56c22ed2a>] arch_cpu_idle+0xba/0x140)
2026-12-14 02:43:19 kernel (4)  [<000003f56c233250>] s390_enter_idle+0x20/0x30
2026-12-14 02:43:19 kernel (4)  [<000003f56c231a40>] cpuidle_enter_state+0x100/0x8c0
2026-12-14 02:43:19 kernel (4)  [<000003f56be31da6>] cpuidle_enter+0x46/0x60
2026-12-14 02:43:19 kernel (4)  [<000003f56b0ef26c>] cpuidle_idle_call+0xdc/0x240
2026-12-14 02:43:19 kernel (4)  [<000003f56b0ef4c0>] do_idle+0xf0/0x1d0
2026-12-14 02:43:19 kernel (4)  [<000003f56b0ef880>] cpu_startup_entry+0x40/0x50
2026-12-14 02:43:19 kernel (4)  [<000003f56c233424>] rest_init+0x1c4/0x1c8
2026-12-14 02:43:19 kernel (4)  [<000003f56d2a6982>] start_kernel+0x5f2/0x5f8

So this patch improves the code to send out this particular uevent
asynchronously. The idea is to go via system work queue (system_wq)
which then invokes a worker function which then can call
kobject_uevent_env() because the system work queue runs in sleep-able
context.

Changelog:
v1: initial version
v2: reworked v1 as sashiko had serious findings especially about how
    to deal with concurrent ap device or ap bus removal while a asynch
    uevent is in the worker queue. Extremely unlikely but I do not
    fight with an AI. So now the hopefully bulletproof version which
    is total overkill and over-design but may fit to the AI
    requirements.
v3: with v2 sashiko complained about use after free in case a asynch
    uevent is triggered and the ap queue device is teared down. It is
    a weired but valid corner case - so v3 fixes this.

Harald Freudenberger (1):
  s390/ap: Fix warning about sending uevent in non-sleeping context

 drivers/s390/crypto/ap_bus.h   |  2 ++
 drivers/s390/crypto/ap_queue.c | 39 +++++++++++++++++++++++++++++-----
 2 files changed, 36 insertions(+), 5 deletions(-)

--
2.53.0

