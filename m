Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221229;
	b=5NSsvRbWy6pqa+N44nWwaBwZPHUwJlrwiFNlB7Gt6ME27y/BI42hRRxKQ2AF6CQna1Q8
	 mSjh1sS09lll7lkY6FXBDcHJbLyLoydAVcq59/cJSVOzjYZ5ubexnvXfiBqHwc6Pov9Z1
	 E4PzdK+KhKK+hwNnnvEdB9iJ5v/x1kT5t6M6xYZ7hwcFoQTdKYir/reDZ0qggOjNOPaxg
	 JuqpoQSYVWRspTU8Bpyyv2xRffv3qWHt0uuRRrjWYCT76PUScsNcFXNdKenOxuX3OWzVK
	 O93ipNB9qX7dOEjY7HGdTdkr5iJTFVRDaa0ChYLcmftX9C7b8Acery1Bxm0EMsxbDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ifz6+GFWefdmwdIJG+/Jkw+L+jJ1hiUABJYRvV9wLco=;
	b=qnVKxyHpXUmCKNSo0swaPE2x0m86+4LNNDFE+R3W7F8JbseODx6McFmTs6UwnlDgkOMy
	 9tbz1WSpqllhni23nOvyKTA2FzWM4jgltL+l8+MTvrTDut5wD/veGcDNQ1gteOxWlusrz
	 3jJh55XVLee3Qd4ZJvusYjU5rT/eQ+Wi30TH06HuOBq57cVivBSYF66GIrI70U5x4urTn
	 AIqMXcLKHTeHSSallBmoWi4jIaUgdpZe+Xp3LnnFrBPMhPuLNDyWCReR5JDLqBUZiw9dz
	 aGHKTJHnVum0QcOuENAVEDR164N3iSQdP1XtgBQkAvKvnITc4M+IDswfG6+XcQ5dmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JUqx+ASU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFCB606A325;
	Wed,  2 Dec 2026 14:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFCB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JUqx+ASU
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMI7W2795337;
	Wed, 2 Dec 2026 14:20:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=Ifz6+GFWefdmwdIJG+/Jkw+L+jJ1
	hiUABJYRvV9wLco=; b=JUqx+ASUAEvBJPPI7nx1gVNL060EshxVqgGDJdD66ujt
	AtxgxpO4QATVeZasOw0raTQdsKyA3XOkY5fK1dRDlojWVha83hT871BciifWrtSv
	P1iexBz06/FrdkWEZ6BZCOZ4f6nWURTT2ilI0uiStY2H+15IVlkebW//NFY/DZ/q
	uZSOpBp4KsuxNZVpnMWNb8JzKZ+bqH4Vukb3Cd8dJ7gO3JaN+cvMFljDOK6Pr1zF
	ps1fABc2jMBWnlmhVpbqNtNTamTBjyvAsZ0aY2uQ4+w/rzAykrL6Benqe4g1QKF+
	lqMr9HbiJVGAEzY62MT0uOdY9eJCzs4iOHsnz2C3TA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmta5gw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:20:16 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BWXmv2799591;
	Wed, 2 Dec 2026 14:20:15 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w5b1x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:20:15 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EKCO046858738
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:20:12 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 197C720043;
	Wed,  2 Dec 2026 14:20:12 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D0EDA20040;
	Wed,  2 Dec 2026 14:20:11 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:20:11 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:20:02 +0100
Subject: [PATCH] KVM: s390: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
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
Message-Id: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3aLU4tQSXQuLNFPTJENjY2OTVCWg2oKi1LTMCrA50bG1tQBOIlJ
 GVwAAAA==
X-Change-ID: 20261201-reset-88f55b13334e
To: Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        Steffen Eiden <seiden@linux.ibm.com>, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: jaJ9VI5tX0NWMqUaOCHKNKTJHuPmmUH-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX0aN1sRFX1Zyh
 oNJ9ZKH3yjCAMa8+Lt6tqavJfxy6zaFYwpfyU7KqmdHr2cbobEKxUN1T1YnClRimKveSWtLZ6v/
 Kab+FsuEXWE7vYRG11duSnjR07NBfJ7E6goysYNG9Vh2uE4DaC6LdKUcn/6owofmOIdDnL3U7gE
 jqRIvJsaYzmQs0MKVQqy0ofnwfjGL0f3NDnGpTBrHClwkJjNA5bus9Hk4C0RznuET3pBHvMWIzL
 TFmIgGoN/dbT7yEuOy1gN85rUwaXR/SvJ6hTDqqVO3vyptaaMDVfcFaJggGgbpgk/x3KXVWOJoM
 2AzIJjdR2hjxZpz915ULsKac399ISP+8XrEUR1RosUbbg8neH5nvOQit20Y3u3wA50Y5pF3+xjI
 6lFkWBcVsbHQf7ilbWy6QH89wGlLm15Z9RQ33/Q25agGFzPyi3fCOM/tqH/hYSG7+Q2lUBV/S2X
 psLijMQ05nxaMz8NY5g==
X-Proofpoint-GUID: jaJ9VI5tX0NWMqUaOCHKNKTJHuPmmUH-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX6481ColPIFtK
 IZx5ImxdgfDzsbrQ179Gcu9Zs3uY8ysT7813wjZeJ5suf0t8lOqfxNh/fGOzpdzm/TbTkdQNgsT
 7aYnr4Ghl/RRIoQ1UYdrigdwYzBiknY=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b102920 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=RTlMc_MdOCn7YyzbkbMA:9 a=QEXdDO2ut3YA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

This fix is a port from Dan's fix to KVM/arm64. See Link.

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu()

Fixes: 0630ce34a00d ("KVM: s390: arm64: Implement vCPU IOCTLs")
Reported-by: Dan Carpenter <dan@pereq.eu>
Link: https://lore.kernel.org/all/20261130-double_exception_v3-v3-2-864856664b26@pereq.eu
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
@Dan: I copied the commit message word by word and the fix on our side
is very similar to the one on KVM/arm64. I hope this is OK for you.

	Steffen
---
 arch/s390/kvm/arm64/reset.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
index e4cdce1dbf9d..45785da3396a 100644
--- a/arch/s390/kvm/arm64/reset.c
+++ b/arch/s390/kvm/arm64/reset.c
@@ -59,6 +59,8 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	if (current->thread.kfpu_flags)
 		load_vx_regs(vcpu->arch.ctxt.vregs);
 
+	vcpu->mmio_needed = false;
+
 	if (loaded)
 		vcpu_load(vcpu);
 



