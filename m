Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386278;
	b=ttGwpJgdjXCXIAA6jl/CT8LkfHrBQ3RYDBPL3QwFDd2yW9SCri2BCtMKBq4+PI3Vu2e/
	 LguypF7EGlYedkuXqyF7zy82Kwjmu3wAUEdetUp67+p2ipasVGoWY8GVzsHJYlz1kWidR
	 /hrh5uc8qh0ujdtWxxKA91Zifiu4NsadpNm9jv6lKxvJGy60FU+SD/g7XB4S4WOG9YbEq
	 ievsGqxmaW3+2o9+aBGCqtkfTEoOC7suRVKFlejJHZH4bgyM3lX4bAab2K7tVSLzOv4wB
	 qZ8i8OoxqItfZLeBRDtq6gM6KDSWJf2viAatnaES01X6t8NQE62/wERkrkCoIQqZrVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KLBLZCIH1a5mdx5AgRPDHUV53fafHhnk1qIGayOfa4M=;
	b=lCgjf/irnErvH1Mk7A3DaLHEb6NIM7+u1s3wWUNuEewUVT2sU4ijZC4b4Mnc65ISRQ5I
	 V4zGiwGMPNrNNposmGzxJkXFuUpgxpbO3TRx2u1G3Oua8RhaDQezy6j7g2Ahnlgdsbjwd
	 YrJkDTmETZQAYozXXucGw6nCQeDo+60XBFMsfjIJsdeT/FJLtKZQEpSlSqQEYbAE1iOpJ
	 wNjouTUCpWQ7+OyZCQuS/D6G8Yz9BJyvMzYnRBUBTDTob3FANDV35i51ElnDxWLZ/Vr9q
	 H/tiW1DZzZrQgSSLAm/tDmKcDPiL4C2wB0koEzUuuTj0L9Q6RzkFlkt+QajpDgmQisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XaX86yfh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205F5606A333;
	Fri,  4 Dec 2026 12:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205F5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XaX86yfh
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ3ej728466;
	Fri, 4 Dec 2026 12:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=KLBLZC
	IH1a5mdx5AgRPDHUV53fafHhnk1qIGayOfa4M=; b=XaX86yfhk0l8RNwBf1kgD2
	BAZzDZtr8D88NZ0m074pi6ELePZbStLomZtKMJqkP29fI3udJEs5PL5N3qg+XVEs
	d/639ll+Ieks7WaHmX+CcEgm7aBaT1PO1M61loihsRLdgQNTAC9ABuE5EWsPomKG
	ZHImH2KP2IZn5X0aPBuojArL8CYy/G16fij1bmAXAuwRvRxRs/2aqATvylrWqqAX
	lVv0+K2/1ORI6FpfVUUalYEXMLu3s4cnASHopB/wMrtG+uZ3+8cBpUpG6LOTvmJv
	aYkwb0DkIlVIrmxQnbcy4L4ngic8d0TA6RB2dA/V5XiGL90GW2mXz+SDSRpgZTOg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghsd9d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:35 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJLhl3120323;
	Fri, 4 Dec 2026 12:10:34 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbngghqh7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:34 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CAXL531130158
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:33 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4F7C858054;
	Fri,  4 Dec 2026 12:10:33 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D39F958052;
	Fri,  4 Dec 2026 12:10:28 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:28 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:20 +0100
Subject: [PATCH 08/10] KVM: s390: arm64: Enable SError injection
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
Message-Id: <20261204-host-irq-v1-8-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2244; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=XjMkXOmFm1/i4WRynM9dIQQHvBN85WrSuKB9HbaR2q4=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2IlYTiN5rNvqWny/nKNl/Y2vR9waH9ZbtKX
 ON2FffM5TeJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtiAAKCRB1INbdJPJK
 J9vGEACrU9ckT8CeL5C3Yrb4n/6CW9qPVBSSx9geV+zG3F875+O6wwPM86c0gRuT5P9XjUZmICK
 bgOGvP+ifdcGJjCn0nOxiMT3n3hL4tWUXN1MFbBYnEkQqZW1KJgElJ61wS1pgNt/aKkv2AfkITA
 BoAML8yIhb8FF7ImRV7fIsBHaXGbPrIMiMSxl++eJfLGt+yq3rODFeYh9z1VujPk7t8S+kUl44B
 JvSkFMTKqPXxwq9xnWYMrpylj/A3iMnIj7OWY3G0o5bPVLbEJnM50TTJAyfCHhRin6CfCp9UVTG
 tgrOF0p9fVF9dtGmu+jZokX4XIQcDJz2WakdBFhCYut0b33Qp4lvOPYMi9EH+ueZjoqiBbwb2xO
 TPWxaTGEzywXSG1UMGzBF7M1L3ujC42B9JPjWcAuHu0Kabd8QngtHATKDYR9Yr4AVVCVCPm4QPc
 CoEUuXSNgs97Ypd7PkD7EzNOllTOW2nSjay4imL/HhkR2qUqW/VsWj+9sNKig9YTtsBBivGKT8f
 bnO7ZsgV+ZQHyp55Ks1GPMok+ZEuOkAXBHH7mH5+CIUcHzvXjsGl/ZvbkEDeXRbjFNynXCELD8n
 ZjCrdgFYsMbOwmhIzCEhVRJSPyBNyaxp85RyaoXh7O6A/zasRms6QMem+ixTQQKJwKz+rFkNOWL
 DQWSsui04CKQOJA==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12adbb cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=a-JWjc2NcxzyMt-nEosA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX5Ol829Zp9L5E
 6GEUNj+PO+GXgI98ZiIaENAnebiWciGj/OHpqiypoB4T+eFHkKCR+ZHwjYue1nd5f+coBObo6qX
 ue80aQAjPs0oMKGny1Vcp8UWkFmSy2g=
X-Proofpoint-ORIG-GUID: Lx2TyD-iBHkWd7D__mPtU3ufzXeIDGUL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX550hisLjNeM3
 xwcyQNhPWQ9D106HAL0hAvAG0uArq5//rIctTj2bXAcpO5AKQpsvaC0WvxlFm4rFLMlY7EbAj1i
 SYAE86qPPXS7v1P5SeHA1jucu6RJDV3uEFikRzMYIg4wuLTAgGQXABuUTTuux6Znt3uG0WxZCAh
 y6nTRiNa7LgHzXldM+aFBiY5il16cBZAGvPcKg49EZMp8QFZhWrHN7XsHDj/qWNTYhW0OFbQISQ
 r2Dwd90hwB1rqlyB38Br6baP1Fid1Zbov18PrKiqkMLMNXCrzLybH4lSTZ6T6BveIxAyYoi7NEh
 GgtNhGHjNqBTMBKOFb1sNx01idKm0piCxfcFQl0vpA+n6chLdx+HQA3mioIrkDO0zHi9idsNr0n
 3JizNEg8dpUa9tjBMRZVtzPrC/E650BMQ4WyFQFxDjEIVd2Srn/xmdbkK8oIBdXieCmI3AxriyA
 /gXqgeA1pqc7J/PIx/Q==
X-Proofpoint-GUID: ufEXxth7XFhz6LGFqi6NnWg3xwpvPHnS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

Allow KVM to inject an Serror into its guest. On SAE exit re-sync the
SError bit HCR_EL2.VSE bit with the HCR_EL2 value saved on SAE exit, as
hardware clears VSE when the guest takes the virtual SError.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
 arch/s390/kvm/arm64/arm.c          |  6 ++++++
 arch/s390/kvm/arm64/inject_fault.c | 15 +++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index cc8453bd820c..49e2ffcfdf22 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -525,6 +525,12 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		vcpu->arch.ctxt.elr_el1 = _vcpu_read_sys_reg(vcpu, SYS_ELR_EL1);
 		vcpu->arch.ctxt.spsr_el1 = _vcpu_read_sys_reg(vcpu, SYS_SPSR_EL1);
 
+		/* Cleared by hardware once the guest takes the vSError. */
+		if (vcpu->arch.hcr_el2 & HCR_EL2_VSE) {
+			vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+			vcpu->arch.hcr_el2 |= vcpu_read_host_sys_reg(vcpu, SYS_HCR_EL2) & HCR_EL2_VSE;
+		}
+
 		if (vcpu->mode != OUTSIDE_GUEST_MODE)
 			kvm_sae_exit_handler((unsigned long)vcpu);
 		vcpu->stat.exits++;
diff --git a/arch/s390/kvm/arm64/inject_fault.c b/arch/s390/kvm/arm64/inject_fault.c
index 33f40c5188c9..82c924c45a81 100644
--- a/arch/s390/kvm/arm64/inject_fault.c
+++ b/arch/s390/kvm/arm64/inject_fault.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <arm64/kvm_emulate.h>
+#include <arm64/esr.h>
 
 static void pend_sync_exception(struct kvm_vcpu *vcpu)
 {
@@ -80,3 +81,17 @@ void kvm_inject_sync(struct kvm_vcpu *vcpu, u64 esr)
 	pend_sync_exception(vcpu);
 	vcpu_write_sys_reg(vcpu, esr, ESR_EL1);
 }
+
+/**
+ * kvm_inject_serror_esr() - inject a virtual SError into the guest
+ * @vcpu: The vCPU in which to inject the SError
+ * @esr: The ESR ISS value describing the SError
+ */
+int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
+{
+	lockdep_assert_held(&vcpu->mutex);
+
+	vcpu_write_host_sys_reg(vcpu, esr & ESR_ELx_ISS_MASK, SYS_VSESR_EL2);
+	vcpu->arch.hcr_el2 |= HCR_EL2_VSE;
+	return 1;
+}

-- 
2.55.0

