Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438723;
	b=3J5dMP7P6d1cIcYYeo0Ezgv8aer5zz0JvC1dNK2tu/bhCBYcg6yeI5qHL92X7tJELKgQ
	 Toi8qMSS+y0Frvw+YWmaPGXZ66cM2WN5qq+4wSoYzgDt3NU0X5YwSMd9mAiggKLGqn8xM
	 fBw66+9FmG5HrF5n3xxqKJ3xzsWN8BSiAXdAz4ly2GNUlnJWvvtLGUtNb9kcu1kRAxTb9
	 GAne/WpKue0+UYx37A4Ty/iPGbamUzZ+YVp8y7/nglZzEawEPbsUDEyH5VBAAY+3/NfER
	 y5jVi3SZrD2BVAaYm8HUo7azkj9tliOwLn2KSU2G1pD5jN/IQRnvFloUfJHJbHCLg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4WqaI8rEADslEKd8hR+JYS3NxPAA0gaWI1m5XZn3GW0=;
	b=4XmHRNdybKg4MS7zkmrF2KBnl2eJ2KlnFIhwPWeTpE/Yu5B03UokNW1li4BDfZ/QOtxe
	 L9oPjAYuek11vfONDEaqD9/z/JKlUJRuld3YDYRt1n3CUCaD2cCU1CmGRFgfSQgYB34VO
	 7w+qF5wTh7D4hAEgZUVbPT8FE8+JWNQPYCnbFdWp+aT9qc4eWzcE3ZSpiE7ifVDeoRoX0
	 v5U/7rLZ99sW+3XBQb4IdWpub25dHLVyi8Q6o8uHC9z5wfSHxO6pyNy8A8MpKnTXMLTGR
	 6F/Y+eR96FFCRkbAg3MSI4vm9UZY+gF3fId503MksGnP6NM6R7lTHMUFgB/s+Bv22Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i9h8kBMk;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA4606A320
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i9h8kBMk
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0S0Q2860783
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=4WqaI8rEADslEKd8hR+JYS3NxPAA0gaWI1m5XZn3G
	W0=; b=i9h8kBMkbaE1OVwZSvUYLUTbdUTbP6jFOlhb1GzU7rIGcmWWI2Rp5Lhpk
	42zVbr05UZtkcsI0mkUZfYDbQV7FGuzcHdMzqiawkY/4Fb2Fu573Y627++vcwbF9
	fb48HMOr4OWHN5wHSsW61Pnc42dJBxUPy50vaYh08PDJ3K/T0TRfCE+rmK4kxc+X
	234T6NL9srxBbBP2yy0XILnVCIMp9sdgYsXVqQPSjGFkDcnlSBnY6BlBmFRtaVeV
	Y8WUxYjc8RxYtXxF6TTS+HjZu4Otl2LDxrMi22zzWezZg2q+VXCENfHS9dgRN6qH
	/sXEMLIyo6ojwi3fUX8RHqRX0K5jQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwxtw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnJCo4177543
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:57 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pte26u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:31:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGVuY623593564
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:31:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1123E58052;
	Wed, 16 Dec 2026 16:31:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E8BDB58056;
	Wed, 16 Dec 2026 16:31:54 +0000 (GMT)
Received: from freude-VirtualBox.ibm.de (unknown [9.111.146.170])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:31:54 +0000 (GMT)
From: Harald Freudenberger <freude@linux.ibm.com>
To: ifranzki@linux.ibm.com, dengler@linux.ibm.com
Cc: freude@linux.ibm.com, linux-s390@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH v4 0/1] Fix issue with sending uevent on SE associaton complete
Date: Wed, 16 Dec 2026 17:31:53 +0100
Message-ID: <20261216163154.32437-1-freude@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 6cBL7hZPHv0vFH7ocv4gZgumKq08zRSc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX3KBSjFr0yjSW
 7Hlmm+kijNFc9jQBojcqboB/C1HmGxth6xLBqatKt7D7iDcI/Xomc09pPumPIx39aOI83ABt4DO
 BRrBTg0es7mvqP1/uBJdZDa2F8qq0XM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX0zXerK1nqLl/
 7kpO8Au9t8CpowkpB566uXlxomGv6q8tS8BG6lhSjV01I2ji3Evjjui7E6qsvunkXVbwWLEHVkO
 aB/AwECq69wLQX+D3ydi8koUnnXTDbL60jy2l4NVHuoLHYHSvFqWfQtqC/gtyGXM6USl2kNdKN9
 msCB6oWHY0/1yER9yC6b1h1oQVUZHTiinLXjQQGLi7T26tNBlg0SQ5SLzI2Abvay4Xxl58EeIRp
 fZqFfHIjA9/mDcHf39Xj6cc9TOudx2y0b8TcFTVmxgnDkQYGxTLcBv7V9N4Z9ZhqohHj2Zpk+FV
 R9kfrZV6aTKic4LcBz5XpN3jlJKMD+TQigLocpvpjLQ6Wb8q1czw3pUbjFxQGw3B2Q8q0jxChLS
 8GoPMGrLbOza5NC4qaHhyhT1rHEsD5owdn2I55+R9O5Pg8FT+H4rJzsLn8SESaRU5YVfF09qhRR
 aKFwPvB4HjSS80yLdvQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22bcfd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=Nx3JNWwqNMO3gHGDJmYA:9
X-Proofpoint-GUID: 6cBL7hZPHv0vFH7ocv4gZgumKq08zRSc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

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
asynchronously.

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
v4: sashiko ripped my v3 into tiny little pieces. Seems like approach
    v1 is in the end the better solution. So now v4 which is a v1 with
    the complains from v1 considered. Note there are still concerns
    about the asynch send may give one spurious uevent in case this
    queue was in between reset and bound and associated again. But
    honestly things like that happen always when something is
    asynchronously done. There is also a complain about the callback
    on the work would be invoked without any protection if the AP bus
    kernel module is removed in between. In my opinion a really
    acceptable risk.

Harald Freudenberger (1):
  s390/ap: Fix warning about sending uevent in non-sleeping context

 drivers/s390/crypto/ap_queue.c | 38 +++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

--
2.53.0

