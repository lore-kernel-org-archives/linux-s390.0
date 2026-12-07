Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666105;
	b=P+QFXZTbN4NxoOtExG9+q50ETF5xuWVzxpoQrGbzKO31DpPyVWnSQqKUSDkZLoocaGLc
	 5hPFUI9b7ltEDi/JvRaJaPepiNyxzm1HPWwS9yonU0egaKbUzV8rdKIF5LCuGOk+50j0P
	 I38LddTgH5tdtkt2Y5scToVRNhk71nwfmd18JukEhQbn85CwD64QCXbi4H78XWjQx5xoW
	 IBGS66WCGTjFJQXs1hRTcMHrJAW0mYBGuI7/kEUQbu4PLzOVrmPIpzRyT+kidN4Y+1opx
	 JUtVMSPpBk5FC6pDYpXX4Wmcvo5Or47NGKAqoI0xniby31VvJa9FvluqGi6cYBG3I5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X40y0eyJQY4DcXYAOxeXcnofj9sV2V7nOcXr/2NfD4M=;
	b=1kfKs1s0JY0MfebRxulKzj/+VGwA5KjbSPjRV836RD/RXfrHE3/jTJce1ywoHK+7Cdby
	 /qD1EUWOu1OjpjL8Ts5SLuZpgcPYGba2ThBZ8m9Lwxx9a7tc+cVbFBA7k2zImhDw60gH0
	 THvtscvauCgzS3auggcLBB4Q8wlXR8QgSTP9sY3ieLn+ulFGp+KeYudmmj+RQmirxXfsl
	 AcVupRo1kpdDP3DLfOE7NdWKshPPIkeK6MkO6b0VYkDfB2EzPgKkNyQ/C1d+mHuYwyL3R
	 HIz8OP7a74xHr+kZvYgIrlOd5V5FM10fi5Wcny1GBt7Ymg8T5MTq48N9aEkRp2C1E3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E9OYilSO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCF8606A32D;
	Mon,  7 Dec 2026 17:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCF8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E9OYilSO
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVDht2799665;
	Mon, 7 Dec 2026 17:54:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=X40y0eyJQY4DcXYAO
	xeXcnofj9sV2V7nOcXr/2NfD4M=; b=E9OYilSO2ei9FNTvrzUaXVMPtEnCYMO8X
	RPNbDmkivWEJyyGMt/tVn+tdHrkt6RXkxa6qlK3qKJZtXaE1XMiwhAhhsOUy3p/7
	/guDIc+UUqV81AU2nvOKNdlubzDQpUY/qLn71buSW5clhYgX8gYUlfsR2PTMZbpd
	bRwoivmX06Kci+jbINnCr4qCyBNqnP3THrzZ6XWObdM5VPHCjHPUJn/iIKIHyzwj
	qCR6EzkpeuhciPtr+ADQppjXD12YtHGY4Pd2rALA40HuMEmTj97wQLSIe/js7MDh
	7FkEXy/AQvpdKnPRgrBrn7dKMw6eliBfDGmtBZ0h9gjV/MNUH+2Lw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca432770-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYI2R1649552;
	Mon, 7 Dec 2026 17:54:53 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gx5u5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsqGP32309890
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1CAFB5806E;
	Mon,  7 Dec 2026 17:54:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F5C458066;
	Mon,  7 Dec 2026 17:54:49 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:48 +0000 (GMT)
From: Mikhail Zaslonko <zaslonko@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>, Jiri Bohac <jbohac@suse.cz>,
        Jonathan Corbet <corbet@lwn.net>, Usama Arif <usama.arif@linux.dev>,
        linux-s390@vger.kernel.org, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/8] s390/kdump: Skip the crashkernel CMA DMA wait
Date: Mon,  7 Dec 2026 18:54:23 +0100
Message-ID: <20261207175424.3406224-8-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX1Prt7je9ZxFp
 08hCWVSVDuybjwZ8+fXnv+qAAmwNdy9nPmXuzhsrBv97z9/RXP7gUAq1KO+eAQFRmm/sxhoCPAo
 GPkuvQ+FtNI+co1TXnY1G4N3eb7HOmZFsuZJlELihiOPHvv06mD/CfccjhkfbCFQej70dO9WQG5
 XWUjBsu9GZg3MhvG5j91If3RKJd67DeaEGs7RVhIlqPa7t6OJQWXAMFsQPcBq8JLnt6+4JzBglh
 609CwN3H2Nr1jw+sfzj2vgZXMzI73158c4BHN2OZp9iDZhR6dCcQF+VgEzBgPUVF+jR+grscgyl
 yE/uAlBrz22EcVsYbENkNFOAPCsDm/e+fqtNprr3qZTt2DBtVeV8AEvMtGCy3X2niFXKkQrSJ5s
 r0YYJRcrteYfuZsWjkbZFz5qie8OSpCkWp/6kG+9Mf374TS1fAFfxTeA0/Q9VIVW1HR/N7+u2ZO
 d1x/BmvJ0QYROoKMybA==
X-Proofpoint-GUID: 7O28FCYkxBhAMQL9lJY_rgjTTwG7TZAH
X-Proofpoint-ORIG-GUID: 7O28FCYkxBhAMQL9lJY_rgjTTwG7TZAH
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16f2ee cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=yY0RN1bv6ftNvu01ybYA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXxVjgvMzfMj4X
 blxTykTNvbjjUwErQhcKpwf9EjQGx14Dw1y87p22Ns5G+WhTdTULNP31KeeGYM7RjskW7N5cd0l
 ndU6OvPHsW/3ycWa9GFZ0U6vIGkJGgI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059

With a crashkernel CMA reservation, __crash_kexec() waits 10 seconds
before starting the kdump kernel, so that pending DMA into the CMA
memory can finish.

s390 does not need this: before it jumps to the kdump kernel,
s390_reset_system() issues diag 308 subcode 1, which terminates all
in-flight I/O.

Let architectures override the timeout and set it to 0 on s390.

Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/include/asm/kexec.h | 3 +++
 kernel/crash_core.c           | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/arch/s390/include/asm/kexec.h b/arch/s390/include/asm/kexec.h
index 9084b750350d..2e15c4fa70a0 100644
--- a/arch/s390/include/asm/kexec.h
+++ b/arch/s390/include/asm/kexec.h
@@ -97,6 +97,9 @@ void arch_kexec_unprotect_crashkres(void);
 
 bool is_kdump_kernel(void);
 #define is_kdump_kernel is_kdump_kernel
+
+/* s390_reset_system() stops all I/O before the kdump kernel starts */
+#define CMA_DMA_TIMEOUT_SEC 0
 #endif
 
 #ifdef CONFIG_KEXEC_FILE
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..5f60d252f4f1 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -36,7 +36,9 @@ note_buf_t __percpu *crash_notes;
 /* time to wait for possible DMA to finish before starting the kdump kernel
  * when a CMA reservation is used
  */
+#ifndef CMA_DMA_TIMEOUT_SEC
 #define CMA_DMA_TIMEOUT_SEC 10
+#endif
 
 #ifdef CONFIG_CRASH_DUMP
 
-- 
2.55.0

