Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726161;
	b=p9qhMBskpo153HIT5zeC5N1k9/hNbhoOQ5D1SS5WIl6nzl5ydHoYey2WQmH4TQWAZeAJ
	 8aw8U0QCGTxiSyRQniDSjnDHiH/FoxcVQdw124XkGGO17pq9cf8tp1/z8GeI8heNRwoL4
	 Or3WCIfQ9+dRloA7Xs6BAwCi+kRKMjQPozKzLSwDdDGkB1RRmK08Ojcs7Bf3qyhY8sfGO
	 YPDLbe3gQNlQSsnr+bDrxtiDGJD5b0oqxxyUdTn7AwYnU69UVLk6pzVGnsu73p7zlZrII
	 easMwxqUsfX5L4WLXkh7c5cawj0jx7VyzDKVLw5wFXNzGXolWDVzA3W/xG6/qMU5mZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SUqGe+Cwkk+HscOwlB5+clCr6SH+jPrQrlWb8TnDqIk=;
	b=dQE45tKtw/jEliDx5/JlQjDOUEgZcKEJKragitVMyLYadR1PG4F+/hGAwkQ1EK2/bgvV
	 z0G73fu0r0gIIm3Vg3lbXPCW3rhXY8jbdKtT0nXRANqLwgH1BiIpbMW3jd5pE4ij0Hauc
	 MjkDdo1Nvmmxudko3s7LmA3F73k0dP1C6vFNVs2daEtn5p7Ud8GkAY00aMMp0P5z7nu8/
	 tOOtVQBrIJ58FZezsaKbPMVU+8uvEL3Fqpvvh54rBQ2VVoeW4/NCgij9g68gMdWhojF0S
	 hXA1bA5lysZeNO0Bt97XPvO4PZQfTOJBn70rcC5sZLZ9dcUeyVnZI1pDjK3ntxriptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cipblP5r;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C4D606A685;
	Tue,  8 Dec 2026 10:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C4D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cipblP5r
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B805p1r3556548;
	Tue, 8 Dec 2026 10:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SUqGe+Cwkk+HscOwl
	B5+clCr6SH+jPrQrlWb8TnDqIk=; b=cipblP5rAtYcv0dBlvmq7AD0dF2TrEFnH
	Xz2aZ5ZvaCEaa0/ePHb9Z3bNiTTv1wvQWFcye5XEPv75eGa2yfyxNiLc+6cfwzSY
	Temt7da7zIrBADG2t3hcWsY9WthmmZxq889Sp+rjv53ZObw87Wm3mx5xKx4tgu7B
	bVfDMssjiGwzeV2P58m6c7iHT02sE3YerqK70IG60a3Dlb1chCc0GKhuj5Lf+DEV
	CvNJHkz2FT+OOdFd3I6SRES5Og7D55ghScMabGfXXrL3P/YXHqPzTWsec8+BYIPa
	fwqx1jr5rv3z1w9yV+dhEbgfzxGVTPpMLM6Jf4FSMDSco+e9P/NWw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qabuy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B883mIX1070793;
	Tue, 8 Dec 2026 10:35:58 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280f04-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:35:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8AZvie60424570
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:35:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DC63E58084;
	Tue,  8 Dec 2026 10:35:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 14EC95807D;
	Tue,  8 Dec 2026 10:35:56 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.155.85])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 10:35:55 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's APCB
Date: Tue,  8 Dec 2026 05:35:48 -0500
Message-ID: <20261208103550.408508-6-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208103550.408508-1-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 82X79WhIiP-sDl_QucGtBqwhGbMTgnr2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX+ARbdnd2SbcW
 Ra9ibykvHtisqTuYG9egVFwPNF3MkhPsLuES/F685cSDYaApA61q1XrgubTVSyYVcDI4rxMgzHi
 I5CyjtCetUe8NfhWmqqSNkv0GYMPOOfP9N7G6hDv+a0CQr0OwB8M9eeV/CzV9fDL94rRQYKKIGY
 Z1da2FXI2kUOSbBxHtqFbhCDKgcqeJ77TAfOdJTUjqH/KJcTSKcRjU5btIB6aNtx7IGufanYmnQ
 43jo7ib+efWvEGKolEqeeCMZa24yrziINUui8N7g17tN4taLCPLtjp9M6BBnXjhhxotuPpakkcH
 L5K66pgw9MjNPoR+Tr24q4l4YePKnOlObgC6mXMEgL5BJwYUfpjnui+LwiNIWHcHht70W9KGHU+
 7hclFZBBI/MFpYdHQgqaLYf3ezP3Rg1uEaOerF8uOZsWM8pIXbGkt+ABgQnjBsL0bpTf696mkTD
 EW41WmRCE+S1dgytyBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX9WkdtVH2eRJe
 Ea3++GxECGJ3LCfd4I50/T2EDrPHnQArvraPyFmEVCeh5Emu0nCrfZR44YVuz8qt7c7//fHj2Z3
 g792TmA+HfiOZBFSc90sLNBD8sVWrQY=
X-Proofpoint-GUID: 82X79WhIiP-sDl_QucGtBqwhGbMTgnr2
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17dd8f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=xeq00XuGDnoCitg7pF4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

handle_pqap() looks up the target queue in the mdev's queue table but
does not check whether the queue is in the guest's shadow APCB. A queue
that has been filtered from the APCB stays in that table, so a guest
can still issue PQAP(AQIC) against it, pin a NIB page, register a GISC
and arm interrupts.

A filtered queue is not available to the guest. Fail the request with
AP_RESPONSE_Q_NOT_AVAIL, as is done for a queue that is not bound to
the vfio_ap driver. This also ensures that a filtered queue holds no
AQIC resources that later paths would have to clean up.

Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
Cc: stable@vger.kernel.org
Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index aac457eb5256..0e4ed7ee88b0 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -611,7 +611,8 @@ static void vfio_ap_le_guid_to_be_uuid(guid_t *guid, unsigned long *uuid)
  * REG[2]: NIB
  *
  * Response.status may be set to following Response Code:
- * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available
+ * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available or is not in the
+ *   guest's APCB
  * - AP_RESPONSE_DECONFIGURED: if the queue is not configured
  * - AP_RESPONSE_NORMAL (0) : in case of success
  *   Check vfio_ap_setirq() and vfio_ap_clrirq() for other possible RC.
@@ -670,6 +671,18 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
 		goto out_unlock;
 	}
 
+	/*
+	 * Don't allow the guest to operate on a filtered queue. Filtered means
+	 * the guest doesn't have access to that queue.
+	 */
+	if (!test_bit_inv(AP_QID_CARD(apqn), matrix_mdev->shadow_apcb.apm) ||
+	    !test_bit_inv(AP_QID_QUEUE(apqn), matrix_mdev->shadow_apcb.aqm)) {
+		VFIO_AP_DBF_WARN("%s: Queue %02x.%04x not in the guest's APCB\n",
+				 __func__, AP_QID_CARD(apqn),
+				 AP_QID_QUEUE(apqn));
+		goto out_unlock;
+	}
+
 	status = vcpu->run->s.regs.gprs[1];
 
 	/* If IR bit(16) is set we enable the interrupt */
-- 
2.56.1

