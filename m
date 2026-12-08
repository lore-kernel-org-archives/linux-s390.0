Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739373;
	b=rRCRhXTL/9VTY0gyi7U4gA0j3r8/5vB6lKvbqbJ37C5L6SXVpxWGv4h2iwPB/XuZZFCt
	 WvXSfUuoKrCbGDci186pxKVpaPhNE4ELyPM/Tethtmo1AZNvteyKGhjFYmcmZBcrw5e02
	 tMjnPjZFaddTk2QpyXPbmRwt52CN4O/WcyQPGW+sM11nm1VsghbrWjEpwbpmlzvVlsb32
	 b+ESSJsIRihFpf9oHMpXld4OGlqKukgIr4pIemF/cmNluFgDDNUOemGcZNJVDFNhQ+hpH
	 IaOQbuR69g5Kk3MMb6YH+duQJv/YJVEWJPOMwuqMijomgrmF8Lmsv6ERnpr9zB+8Zrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739373;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t4ELhvofxEmHsl2I1iGPoccU01v0X7Hag+9jBvAqBug=;
	b=cwXyAxZbujKfk/krr/C0Hy8cz/cm3959UHCsRaTxToKJpInA46b+TlZBRPQhjAZsyDT0
	 8OT4s8lYiUdN4Uzm6fG/WbZ47VvO3B7agM3rb1oWYDo3taWKZvwSwK9Q6Kpz/aoKFWXLa
	 ipO75nmCfcfUYaL89NJlBAm9fwBsMJplMfAC8Pq3yDYELIQ+mReZGfj+djipYUYa9eqfW
	 cS6COh23XkMc4NxzXv3TzKNcyqYsBtIPh+Z2ADm0BMc/srKQx2Oczfa1W0RngiFw8/YAx
	 mXmtn9KZYWGU6W2z06YBTpsK1dfRGtnxX/rnw/IggEmzXC1CycA4P/NMRqh9wg16O8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mbZhehcz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D91B606A32D;
	Tue,  8 Dec 2026 14:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D91B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mbZhehcz
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUdtg996929;
	Tue, 8 Dec 2026 14:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=t4ELhvofxEmHsl2I1iGPoccU01v0X7Hag+9jBvAqB
	ug=; b=mbZhehczcO9FM9t+y3y+2a3UpK1xfJ3T5nnyXnFRucIyiFCoVTHd/3jAc
	c4+ufau228UbLN2PkEKOxkvABWTpVhGYR0kVC/2bPV78SHSmg9BwtbWxIotnN9Wa
	rtbl4Y0t/q2Ey34G0dtfE7mPDdBTxEYBs8AGIsA8PtZaX0grnKcShZ6GHeJVPGwT
	PPhyanZjHgHWs9zwQ3xJ2iXkM4D1axANXfOHgECYjvUhi1TJxLInd4HQrrTbApbB
	Z9YFVYnmFTcqmOGqDOod/vI4pjKqMM6JLXrz4Qv8rCRw1joZOcODmdy41BPXhg5C
	uLZ1s1/Ui69QBER5RufiZOijUFrew==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436hks-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:16:05 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYIgD3401185;
	Tue, 8 Dec 2026 14:16:04 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavtruv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:16:04 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8EG2th36700570
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:16:03 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CD1125805C;
	Tue,  8 Dec 2026 14:16:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88C1658064;
	Tue,  8 Dec 2026 14:16:00 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 14:16:00 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: [PATCH v2] s390/nmi: Do not forward service-processor damage to guests
Date: Tue,  8 Dec 2026 15:15:59 +0100
Message-ID: <20261208141559.31092-1-borntraeger@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX5Bd1Q1zg2nNL
 7VRQPewIfAa6Ty5LGtxeS0mUPnvDr+I0EBlZPtVhQFe8xFYpdaAEc/PSZi42FKhLFI3RXX7jG18
 lJ/UXDxfVyEkCaFwY62loYGptbgWHRhMc1XP93pSkMai8/E7APuCVpq1hF6yJtYdDQ9sPtM9V99
 hSOPjLoCuhm6i9ImglZlTJNIds6Pmy7qcAkVYjO2EUnhjOXA00qDl0G1ODTsJ7TioSyZa0ozwm9
 BUazBipzbeJrjG3r2pEHXP7oOpHdx5wpTcjWvUzsRpntORnEp2DO1CogZzozyJywHfqyWpspGN7
 xpi9FT6akJiSxEna04CsVG2v+8luJe4z2RLa83bPurA9RBRHnY77OpegTR+0FQgTvYYCXzhMjhW
 1eLWOVi3RIgjndcaTDeTP0hcZj59rIBuYImG4nSpinssfqKpnvIfJediHHJlWeE3gcLh0soWbiX
 ozkOmOOdXQhyq9xmQCQ==
X-Proofpoint-GUID: ATVGo3IwOwHOsYlreSEizv_EjGwKN4ad
X-Proofpoint-ORIG-GUID: ATVGo3IwOwHOsYlreSEizv_EjGwKN4ad
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b181125 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=pwZiiHSAhzlafBY4a_4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX7elToiQVoJgP
 /r+GQABJhsXrsXongzG8ckziJrkuLxVy4Jd6PvlxIi/bamIsO2u5vp3ICZBFcDFnqblFaU2Cq3+
 R2BWwbWHlkUcOM+v1Hof5NhG995DF4I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080048

Service-processor damage (SP, bit 10) can be made pending at all CPUs in
the configuration and refers to the machine's service processor. A guest
cannot do anything useful with that.

While at it, update the comment so that it also lists channel-subsystem
damage and move the comment closer to the definition.

Reviewed-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/include/asm/nmi.h | 9 ++++++++-
 arch/s390/kernel/nmi.c      | 6 +-----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/arch/s390/include/asm/nmi.h b/arch/s390/include/asm/nmi.h
index 7919b2b9ac9cc..4df3c292446c2 100644
--- a/arch/s390/include/asm/nmi.h
+++ b/arch/s390/include/asm/nmi.h
@@ -22,6 +22,7 @@
 #define MCCK_CODE_SYSTEM_DAMAGE		BIT(63)
 #define MCCK_CODE_EXT_DAMAGE		BIT(63 - 5)
 #define MCCK_CODE_CP			BIT(63 - 9)
+#define MCCK_CODE_SP_DAMAGE		BIT(63 - 10)
 #define MCCK_CODE_CK			BIT(63 - 11)
 #define MCCK_CODE_STG_ERROR		BIT(63 - 16)
 #define MCCK_CODE_STG_KEY_ERROR		BIT(63 - 18)
@@ -34,7 +35,13 @@
 #define MCCK_CODE_FC_VALID		BIT(63 - 43)
 #define MCCK_CODE_CPU_TIMER_VALID	BIT(63 - 46)
 
-#define MCCK_CODE_NO_GUEST	(MCCK_CODE_CP | MCCK_CODE_EXT_DAMAGE | MCCK_CODE_CK)
+/*
+ * Channel Report Pending, External Damage, Channel Subsystem Damage or
+ * Service-Processor Damage machine checks have no meaning for the guest
+ * and refer to host conditions.
+ */
+#define MCCK_CODE_NO_GUEST	(MCCK_CODE_CP | MCCK_CODE_EXT_DAMAGE | MCCK_CODE_CK | \
+				 MCCK_CODE_SP_DAMAGE)
 
 #ifndef __ASSEMBLER__
 
diff --git a/arch/s390/kernel/nmi.c b/arch/s390/kernel/nmi.c
index 56a15edc65d71..de55711c4d971 100644
--- a/arch/s390/kernel/nmi.c
+++ b/arch/s390/kernel/nmi.c
@@ -478,13 +478,9 @@ void notrace s390_do_machine_check(struct pt_regs *regs)
 		mcck_pending = 1;
 	}
 
-	/*
-	 * If there are only Channel Report Pending and External Damage
-	 * machine checks, they will not be reinjected into the guest
-	 * because they refer to host conditions only.
-	 */
 	mcck_dam_code = (mci.val & MCIC_SUBCLASS_MASK);
 	if (test_cpu_flag(CIF_MCCK_GUEST) &&
+	/* Filter guest relevant machine checks for re-injection */
 	(mcck_dam_code & MCCK_CODE_NO_GUEST) != mcck_dam_code) {
 		/* Set sie return code for host's later handling */
 		((struct stack_frame *)regs->gprs[15])->sie_return = SIE64_RETURN_MCCK;
-- 
2.53.0

