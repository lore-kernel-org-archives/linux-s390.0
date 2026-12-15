Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350278;
	b=WyrZ9OvDr1dNhRQlPYwgLmVTr1kRU3NyTUCBOCNj8aXu5GqmYr3XiOKT/u/agF5N8GRt
	 tIMa4ABcMG79NqpeyU32DW1rE8qaVa3cxRrXzXXW5r9upda08qf+EcyO5xpbfhLKh9BVG
	 a5eJ+uTZSGOWhkyPt8Eli1dLMIhlKs4e6TNJmNdlJunHSIp9bHVRmqS1LMQTkL7IgYrmC
	 DZKonhoOWwnOcdTCezV30I+tmo1jiC2BxXUIQ2w8A9ejPZjjhCd21VkaDrHq0XfDi/hQU
	 OrhDfpDHokMslBuHtRneUQ5vYA7Az6nwm8yFIPI5dGBvkAfRpXSMSUS0jI95EXFYvmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SB32O8eY02G7GlZWB+74IAXngOsCe5ogWqvKKf89i3Y=;
	b=epLJAXqCQZsACFkDETu10aXHVn6X0O+7k0YMzZOiA+xtX9zQyhFxrk4pdTuPLxdyGoQi
	 dpKpNeymDHBEtqpA8NrSLnelM1sl2baqEbF6P+hWlLzB7NA1fGTBXsK2cbtGv4yCE+UsT
	 OohqRqRGshnWw19JFKYJTH4e+IBTN5mocWJvyMDE2kCX2U3hvKZJ4U14CnIn06USqP3In
	 mjR92qEBf6cs2GBm2TdnjLMJtHEcD5KTKRfCFFEqp21k2jTPZXbsI5LKDyOqK9sISaCLu
	 pontKNEVb+Zo5nxSW9s4SbRB1KQnTKD7LUR/3B9nhCIILyv1Ll5v5CdI+g2DnIDqIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lhX1g3HD;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354CB606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lhX1g3HD
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0MBO3135298
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=SB32O8eY02G7GlZWB+74IAXngOsCe5ogWqvKKf89i
	3Y=; b=lhX1g3HDPiADmy7xpsTurBDOI8ZDpdgPAcK+w9uQekseZ48jVPLvjtWU+
	reJGxQlNedMJqs8YTJP20xtnLMjmTSA3F77GDGDFOTpyClZyexz21MgL39t8mAx/
	HmpBFHWFN1pDpQGMe5qjAhjFExO5cDzRztHxCPHWH8p//AEDn/gxeHkQxRDij2gD
	npDGy+3gnSaL22LNpezw6I6t8x3Wv0lDc75C4P/sBMtJUsMCZ30kaR24Ouf+GTc0
	9ETnioL8llEdYJGavzc0VbQXyHDa7Gj93pPe+SqnilzdNCoaxzdy+CFH3EzIDlGV
	nkKGFWTyf97B3nkq2mveDMphgrrnw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemgbq3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4JEo2389057
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:56 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt90tj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 15:57:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFvtb354591900
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:57:55 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 23D6D58061;
	Tue, 15 Dec 2026 15:57:55 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EFEB65805D;
	Tue, 15 Dec 2026 15:57:53 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.143.148])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:57:53 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v2 0/1] [PATCH v2 0/1] Fix issue with sending uevent on SE associaton complete
Date: Tue, 15 Dec 2026 16:57:52 +0100
Message-ID: <20261215155753.41848-1-freude@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX7YxUicMU7eXl
 a5S6S1dfuYMYx1FZipeI2Y4zgjOdptglgknGtu3tJgRgd+aGYonkSGw18gfDAjaP4xTHsCn5twy
 vp5TvVsDinka0KuVRQlB+9XvmiO+tdg=
X-Proofpoint-GUID: euLIjOmqc8nIznzaSs0B_YHWFzmdu8nq
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b216385 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=Nx3JNWwqNMO3gHGDJmYA:9
X-Proofpoint-ORIG-GUID: euLIjOmqc8nIznzaSs0B_YHWFzmdu8nq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX4hu7U917gbJg
 0GGcHDSx3Xg08gJ1szLMyhJOMuRs3K+M9XLX9NoIil0Xtknk45+gREiGk5KDfkGd4+XCNyUuinm
 5fDiQC4XGl64JoPQi99FYNua1NKyKQjMqxjTdm0XZDv02y8UGCM2RD9KNpDZBaxT7hvYiGjgzNi
 4b1pOqZrbkdR3TMQ9AdyehqXQNECcU7yCFMT/3CyN+PJMGtMXK9MVY42HyGadeB+TJ5CFw8DqlP
 e18Iae0XFRu+eo+2CYjHfQ9QI5KfrZifODDFIXgo9l5+TKLqH26rzCZmARKQ0eRvthYu9me0GVS
 YdCrXLhHPH5/seV37sTPylw+eQcAq//641Re7f2VJFPe5NX40zt0BcyQgeOZMiRIfl3HYhCQZA6
 RO/mt71p9sTf8ovV5VTRISA/3Ukh5BKAfoGdTE6VyIZpF8CBNEuPirG+F9w6hZrLKkSIo503Nk7
 OSSmMyR/nLFhCPHCc9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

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

Harald Freudenberger (1):
  s390/ap: Fix warning about sending uevent in non-sleeping context

 drivers/s390/crypto/ap_bus.h   |  2 ++
 drivers/s390/crypto/ap_queue.c | 20 +++++++++++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

--
2.53.0

