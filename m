Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882820;
	b=C3t3FBMb/fu0CXMjcosIUL1khAwtZIII1UaYUUb9BS2geEuE5iNWPPj168hwMIuB0Nhz
	 pTw7zEXapL7H8PNxQt+9aPtOrH+CDjLjMCQeaQ8w6vQVLjdrtEweyaKT38LfuyxEDm547
	 oqgxwP7b4hV7FZsbawtytxhCiVFFs9VrlpjFCNyKP8hAEOVeLr7vwn8PIiUEWTi9WQ0Vz
	 tg7ZneUkWfVDxLIumgdl+0cmj2rdYGD2rc1aWu9A4Z/vUSig9zmIK6wrrKpTDrlO2loJ3
	 c1aq+ArHsqWBzysRz+mVaQhuWkvihs5sEr+WBMUnBpQJTRUgx1zn3H2Ni26sbL+Ya3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zM4XRvu3UrAiuKt3abnKGq6Dq/EWnk0v2OBIaYak3kM=;
	b=TXjCdY5L3K/VFtsalVj+nPQFSkWa4Uf0KgyF/6lJu05INdG8Sv6JVw4E422D75DBsORX
	 g8T4LakMPK2QkCsqKFGvdaotxgLaBrHGm19Kmc/Fize3CbOhQ1P6g0N5ybHCW8UiLf25o
	 HqorGEuD9yrmu7UohdGbQpPf0qkM6YbO5oCd6KtfDs7ZHhBwPPeT0K/uW0agQEuy4V/pq
	 9D7Ql96kVW/57+IP/xjSBS40hO5nTURjsTbmSK235p02gATOj0EDVFACuy8EFsHUDu7+G
	 JlyWAKo1/nmX/LMrnaIkher4oqrMzyLINbhbmXnh2M6B7tmioffWTpcfFd1d2vbxYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ofmb5ykL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25D0606A684;
	Mon, 21 Dec 2026 19:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25D0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ofmb5ykL
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUAJZ346279;
	Mon, 21 Dec 2026 19:53:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=zM4XRvu3UrAiuKt3a
	bnKGq6Dq/EWnk0v2OBIaYak3kM=; b=Ofmb5ykLWgkyLecPtmLnMTN0TYo/Y/VgK
	uIHGEnAIruiRVwqUgZP7u8QW/sIddK2FbQ9Qj3GrcTSHaOcVe7yFi3NVc4+LeOyI
	A7X+dFvSeSdsuSQjyA5Nt1hw/7lmuBmg00ATlBWUr/9I9OhFI87ihpGEzInEcFao
	Vna2JgBmYfFfBNMWxBxz5MDQCE17A2kLDmYWgBqjAzmSChjRbfiiniu8jEhl6kyd
	xMLMqUw19+FldFEGN+SUj1Y2Wg/bmXPeIrETWiR+srizqh++kZI3baJ9PxNAEQ2s
	8KSgC8njhLvJ6tcTldMtB7DFjfbWCarrbytlvpqfVrxrvHgWRP+9A==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm2ekj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnK6n1190042;
	Mon, 21 Dec 2026 19:53:38 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jx5n6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:53:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJrauG9831184
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:53:36 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 821015805A;
	Mon, 21 Dec 2026 19:53:36 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B32AC58052;
	Mon, 21 Dec 2026 19:53:35 +0000 (GMT)
Received: from li-2227244c-2a68-11b2-a85c-fc811bb24bca.ibm.com (unknown [9.61.137.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:53:35 +0000 (GMT)
From: "Jason J. Herne" <jjherne@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, mjrosato@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com, jrossi@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v5 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues filtered from the guest's APCB
Date: Mon, 21 Dec 2026 14:53:28 -0500
Message-ID: <20261221195330.160808-6-jjherne@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221195330.160808-1-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXyVJ9cpqV16Dc
 IGNmltX10tlHP4BwRrgYhh19cSp0NzIC6xID/9CwwoIb8auhPCJKkWw9SUANnjDZPCnYARaKJoY
 i92p9Eto9FrCKC5QaSJq3bWdNwoK+/1shlp1CUa4BrbqJJ7IRNxiWFhGdUNF0wSwujXkjGtXTDd
 ugr2EcaERdlAE8uOrdtbRElO8kPyJBEYPJORE79iTkQo/kdh7kgVTLyeiuDRXAWSUKbXN6Mce6L
 oDSdg8+TwVouwQtT8onej42//poequFwOGbmLEguz52LDJ5Wyqpvsx29XI37fr5HlIhPGwEjrZq
 8S2yCSDEWM4G4qrhlv4fXJgKNtu7f233RS1L+2n6kPcq+fqSRfmMb5OjLXVwo+rc2JmfSnEl4uE
 rXb2nN0q8bFo6VJeQ7uOHV8cc7WqJiQrnYbz3kho+ANgKb7vydadYrOzybdcww284NpyiW4u+c/
 fRf4QP3Yo3UtS+0iDjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX6WFSP2XNa+x/
 bM0SrxNfBsW+YXYIEBFCCn0Y39xM7FdkctLMNaPiXBeAjlWeTP14+8kbzq6I8iqWK0d6E1UrnLt
 S8ezZuvlBh9rkhnRIN9AShVgiBWRYqw=
X-Proofpoint-GUID: xBZ8NU_WLY67XpzCKKHTKQUIBGyjDZjg
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2983c3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=xeq00XuGDnoCitg7pF4A:9
X-Proofpoint-ORIG-GUID: xBZ8NU_WLY67XpzCKKHTKQUIBGyjDZjg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210045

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
Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>
---
 drivers/s390/crypto/vfio_ap_ops.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
index 8b1e585047c7..6fe6f7f0b3b5 100644
--- a/drivers/s390/crypto/vfio_ap_ops.c
+++ b/drivers/s390/crypto/vfio_ap_ops.c
@@ -631,7 +631,8 @@ static void vfio_ap_le_guid_to_be_uuid(guid_t *guid, unsigned long *uuid)
  * REG[2]: NIB
  *
  * Response.status may be set to following Response Code:
- * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available
+ * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available or is not in the
+ *   guest's APCB
  * - AP_RESPONSE_DECONFIGURED: if the queue is not configured
  * - AP_RESPONSE_NORMAL (0) : in case of success
  *   Check vfio_ap_setirq() and vfio_ap_clrirq() for other possible RC.
@@ -690,6 +691,18 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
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
 	/*
 	 * A fenced queue has leaked host memory on behalf of the guest; refuse
 	 * both enable and disable so the guest cannot cause further leaks.
-- 
2.56.1

