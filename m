Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651106;
	b=KQHjwGuxfzgMrNaQAR0KX/mTWujkG1kw3OFrGegiBspOUGkWAlCpaXzZGAcLQ43X1x4H
	 XOqu9doyQQdFIcDd1ZdA0lAyd6EseDQtwzsx2anPtyFrTZxp9I257clGhCC+0nev5lr0p
	 lxF5rYs6zEJjn5czz3A8O7SDXT9IcATOTOQRPSEp+ZqIy89FKFmKyGWCcdwzxuTExOY0T
	 mMK5zgyvOI3dwG89rz/1tGN35aVBgrriLXXhe8s3a5gBKP1FKUe29/a4v3M0PRJ30GGo6
	 xCGoG8ITydF29fALxrc+nVSFK+oG/2Z2o63Ip9ss3h3DDSBjNwLx9TG7JJpE9zBGygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NEn2Qazmo4gODTlbslxIZFM+OHjf31zLmctp5y8kuWg=;
	b=XVh+N4I0LJY4XFrkhMjW/rtdplWZL5QsPe0qQ79Zrp01X/YklGkn+Vn24u19bjyFFRjQ
	 /YQ8MzBDUe5dkMJQeO/bJ/+4QRDm7oOjVMeVoWHN7Pu8MTRisEGT0hLxGhwlv2vHeByiG
	 +PKfxx3Gqet4/J87bB/3He8eMEM24AMfnDSXer5xsR26tgasccJ+EdmJ+9/eHEIcDRNHs
	 aK1YZLoKtHoTzXSFpzpL9ILXmuTgYTTSMv8L9zpWYSqBKLkmbgNrZWxdXKXd/F87eCmhY
	 +Sbjnnt9MWy66qr07eE0S/usvJdRiwRZnbPOMuXp34VBiWjSzpGVqNtruWnb9P4QycA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="c/ZoiW3w";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667A0606A33D;
	Mon,  7 Dec 2026 13:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667A0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c/ZoiW3w
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUISH1898603;
	Mon, 7 Dec 2026 13:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=NEn2Qazmo4gODTlbslxIZFM+OHjf
	31zLmctp5y8kuWg=; b=c/ZoiW3wGCZqY1xYfi4vgkPrC0iw3Cu9bK0CrqMnbCjR
	i3shQc/LAGNE7H8pzsLESmdbt/nF8LNKay6hMnmQmIwrOKGMYkO/N3xQiQj/eZoz
	0GrYif+/2Fx6NaQso6m+U0nXhAJj/eEag9TWO/ep5V/SmhkKkD5FlQaTw4xKt2pn
	Sgsm1tY7guHP2DQPwsgV59YVTyq0/t5/BgJjYAN24ln2/bPBU/1uCtbrY0+eLMHZ
	FyjiMcgu2skw0gOVqoDf728PBGezEZgDkVCfL9XthgnBzkUsJiz3LEpuaa2mzN01
	hYqg89+A1cuJHlKxwUMl8BygQCRYbEbv+YiC5jMJ8g==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c8xxp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:45:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYE551242977;
	Mon, 7 Dec 2026 13:45:02 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gw4cd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:45:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Dj1hR25887410
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:45:01 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CD0458059;
	Mon,  7 Dec 2026 13:45:01 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72AFC58043;
	Mon,  7 Dec 2026 13:44:59 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:44:59 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Mon, 07 Dec 2026 14:44:49 +0100
Subject: [PATCH] KVM: s390: arm64: Make __ctxt_sys_reg not evaluate to NULL
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-ctxt_fix-v1-1-4d72aad0c127@linux.ibm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eSSipL4tMwKXUPTZINUM6PEVGPDZCWg8oKiVKAw2Kjo2NpaAPK
 UKDxaAAAA
X-Change-ID: 20261207-ctxt_fix-15c0e62ae31c
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Dan Carpenter <dan@pereq.eu>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=GmhUu6xCnkezGc/6QvYnKyBGuIYT8qAVp5xkE3Dh0v8=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrFrhZQFBbVAF49x3KFBLMfCOMNQBsrbi2Snarc
 2R3U0Bb+CuJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxa4WQAKCRB1INbdJPJK
 JxvmEAC0hB6uIp61yUkteeQS5/ec2R0Z4Mgd++bouCURrjnVikA/a8VSsUjgLe5Cxv7fXqfYgRh
 RuYDVqCAJfVb/gTvLmriQ6mGdu40A2tGtxnIlPTdSzeKKW+zrmxtQy/ICffjFZRcraEsGHluS0y
 kRLD/KQR/ZFDnZLvmQCfadKJ8Y2u3cZ8XuZ2kJW2Gg7RnL1HyPXFmlVW7goslSBBGrol5Py/KY3
 rV5xxj3ZW1ZCJJbAdQoHYc/oKmirOe2aC4tUx494dXwc2eeZwj4m14Hgdar9xhcPLJu1FWY5gFJ
 MHln6BYj6KAV+BpiBreZVsjPrLIG0iIjkVRo+vobT+ygL/r94chL3D81fUH/36Obd7CWUhZ8kKU
 KaRr6Aj/d7r81etYRyk6+uimq/37AKjJseHtO0DlhOl5fwMPtfttd5eSLHiynVl1PaZ5IQuvTsd
 RJbJY7HjFSu0EYzS9PmWylGs7Lw/+jrnLH7mQ68l5UElMz4swuEIFnmc5hKfQYzrZnSl2lwDzbI
 fmexk3FmiOtcB1VDdnXIpucs023tZ9x2qmmrqGAnOAE1ZlAS9qIC6EUzo9+FqOj0psH4hbZNRB/
 DxDemgzXquT5iSoA7aM+b6uYqkJXUrlZrE6c4O7GFqKoDS+RVMq/Z8o5yEMAywH50EMno/rdDdK
 YSeWGwMXIpjD6xQ==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16b85f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=UdGZYdMePRjgRunwHLsA:9 a=QEXdDO2ut3YA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-ORIG-GUID: LEKS0lahifTBtY8-RJjOzeoTxB71ei6D
X-Proofpoint-GUID: LEKS0lahifTBtY8-RJjOzeoTxB71ei6D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MyBTYWx0ZWRfXydGkHElb7TUP
 imi32fJBWT72BBZ1fWHp3wch7i3ONe6Omh7kev28qKeicievRrYA1MdWypYkuolXvwfl/vsPBQo
 3zawkfsDWUA6UFZYMXcHjcxfgx3DiTE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MyBTYWx0ZWRfX+vg5q3dHb5yd
 ZRWCEAx3oQ1CNXsK2Mju/WMkBThaKkyNZ0J58Kb9KwzV7nAPuODK2W52CFjLJQpfA3o8fjKWrIr
 AK3n6/d6t/+/HxT6zPBryAbSPentACXhPngyZwTSj2rEduzWu+h5xsP4UPN13IHNk/9yr8V75SX
 rHu10n7NIsvWjx2h3QtRavzarvhNoc86ke8BKt+iT1NTmY3B/riX6ZfVf/pj8eAl+SMYdz63MST
 rTZmji7V2WWQHgnb74dRI1vS6P6PBeH9ivX3X9vHR3dLqO7hmHvtPUO7xT+GxLjUi9CshimadLo
 SqH7DPSqp/OTcGNhqQRUlvpKoTw9LhLw67Bfz39xsZOLbGXj+bQqKGF9Mili+mCm8Z0NQYvha90
 XumYCt+dG/10Mc7h8nmA7LSIISmFFcn3YwENNmfTwAYvMiir1SgchSv1CObER6F350pWKBNZ2wE
 H2TjJK7k1ZFo67MhQbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070043

__ctxt_sys_reg evaluates to NULL on s390, which may cause unprotected
NULL-pointer derefences when the macro is invoked from code that expects
a valid sysreg context to back it up.

To avoid runaway memory accesses on arm64-on-s390 KVM before a real
system register infrastructure is in place, work around this by
returning a dummy reference to an existing kvm_cpu_context entry instead
of NULL. This should be safe, since these fields are never used. It is
also temporary, to be superseded by the introduction of a real system
register infrastructure.

Fixes: e6c329180d1d ("KVM: s390: arm64: Introduce host definitions")
Reported-by: Dan Carpenter <dan@pereq.eu>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
Issue discussion in this thread:
https://lore.kernel.org/all/20261204-double_exception_v4-v4-3-523921511673@pereq.eu/

Superseded by patch 18 of this series:
https://lore.kernel.org/all/20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com/
---
 arch/s390/include/asm/kvm_host_arm64.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
index 3e69724f17c9..38d508097419 100644
--- a/arch/s390/include/asm/kvm_host_arm64.h
+++ b/arch/s390/include/asm/kvm_host_arm64.h
@@ -28,7 +28,7 @@ enum vcpu_sysreg;
 #define KVM_IRQCHIP_NUM_PINS 1
 #define irqchip_in_kernel(_k) false
 
-#define __ctxt_sys_reg(ctx, reg) NULL
+#define __ctxt_sys_reg(ctx, reg) (&(ctx)->spsr_abt)
 struct kvm_cpu_context {
 	/*
 	 * These are just for 32 bit, which we don't have, making them RES0.

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-ctxt_fix-15c0e62ae31c

Best regards,
-- 
Andreas Grapentin <gra@linux.ibm.com>

