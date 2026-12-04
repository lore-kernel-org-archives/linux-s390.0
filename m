Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386261;
	b=EweyOeoF0lit3TdvZnsH73XgAyrD84bHtAfD1NZXWSLn0e8qjEFAPPNPqH1VS6jyaen1
	 ZpKdpV+rN2zHCwLsfrCmRGJe7zSuzQZHXfxOZMuVYvpWSJr/F5CvytPiY3Qdhajwij3Ph
	 Ha/HvzFu5ZapKqrHiFZAGf9rP36m57Fmmqilf9aCwvYJ1B0xt9Tgq2MYm1zEt4173HyYH
	 68D7oAL1olWZBxwVZPdS1LtPlBK94BZp6e45cSZBpf4F05KZz3YPJfuoMab7p5s+DlXSZ
	 6KA5RA67MPq8qg4P1Boinh4shoAGwHAI9RnJxl0dm3nwWJAuHqHDrQw/LUn4zPl29Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Z9H4fj9pIEjKrmeDOGLX6JoiD1H+mDCvA4QcElrnrg=;
	b=CJfTp98dtd3BS4AoJpbl4QWKD0C1BFAW/HVW5LfqacLio8Df3xkO+Thfq3YFQ7Kx7c9j
	 THVNhSWgzMxeRtOEyU610vjC3qm3Y3qOVnLvhLsU1GeITbNiZKppUBRFDx4VjZwhPTsHJ
	 ToeBxoAyYPc8O0+YEh4UWjzhpVIMpR13Gd6UvVXtHEdM1IrUi24MCcoldpsaBqhG3RusJ
	 G/RKfkTq+5dKScOjpQ14F3VdYj/8qZU7rFhpURYFWuRdqEyNMbzWDfcrvrSSEXL5KzuPu
	 ljc1OB9cum3Wf4nu4Q1iw6HGwCkpEot3pwvrQShCGf3jBHviYzhnZrQpRFvC2EAWYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Qgf+DUVc;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8B2606A32C;
	Fri,  4 Dec 2026 12:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Qgf+DUVc
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYnrc728081;
	Fri, 4 Dec 2026 12:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/Z9H4f
	j9pIEjKrmeDOGLX6JoiD1H+mDCvA4QcElrnrg=; b=Qgf+DUVcld6YIxjcfKh2kL
	V2KrRmdF1n377ZWfWL8PoNbmTyh+0SQyL2OgPWkA88WSVeHQr7/hUsi2XxO16vks
	d6KVVd4QVn+rX0udoQgnKi2tsHVpzqSC8zHeVtsMRsrQO0FSvujpjEknFwUkSSwo
	N5QtY6UdkeJKq+QKqf2hUdaKDQtbeeP85oWNZuZjhFjt77Oqw3tv07iSb5pUh4UY
	6UGhsQoPAZrWkT8x1fb9SDHsWxXurRZefDTd74Akg6EDv8OJFRMcwohn03aiPkTD
	cfktl/KlAON2Hfln4WG9EeY0Xhie+Uk4RmNf2weqPh7ZSI61/zA1PPOCubGIQpqQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghsd8e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:20 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJFeP2050920;
	Fri, 4 Dec 2026 12:10:20 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9cr3r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:20 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CAJJx28246608
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:19 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E334958045;
	Fri,  4 Dec 2026 12:10:18 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 69C9358052;
	Fri,  4 Dec 2026 12:10:14 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:14 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:17 +0100
Subject: [PATCH 05/10] KVM: s390: arm64: Enable host irq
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
Message-Id: <20261204-host-irq-v1-5-a8387ee8a380@linux.ibm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=59DGMdHMTZlpG4radoOjcXVSzFBflB1wvuL5C08g7Co=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2COsFqPx8AmOknTAa6GkA2Vf5P1ZYqy1YfZ
 n7RMSOc2DSJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtggAKCRB1INbdJPJK
 JzSLEAC6/YfLUuLb7o+qiEx6Q6K749M/7rsqxjTBXHRRAr8ikoHRpMCgsFLjo89V62j8N6q0U/W
 35PBhB2cl9lYhc+OOt0t2FXiX4tD5bNt46LYtCcnDgd13L2X0LjRvoEXXc/SIZzQTDckp4oxxgb
 0yl8P372HvowjWDAMMJqvd/lMyUvqCsJUmKzo3LbRccxsEE/4l/OOWJHFHZvacegOI1LAZrNvow
 eweBYhZAqcitEIBQAvGKXbgEKWokUrXmt2lWS6A5XLk/UREx9mVZG370c1h0aB9BBx3siz0J5q0
 LOkdSn/g5HWS4QkTlH3yeaeQYH94PyWt3lxdOLzp9/G7VLNuJvIzMIutuPGQFeO4yFe97hINogQ
 TDWK2fZxW7bnHKA5BOvh/H76+g9w24JtwnH3X4eael5XIIFA3P3DofaQDK8XtGxTmc7TIeKU9M8
 rGBdn7CpFMdYUdswiuKai+a0B72Z+0kdgSblvsZJQkRcjgUkie3OvqQPUVGwadTk/fZyXebOt+K
 0JSVh1xB5JqaJ3OIf9IGGIWu8WqQvmOUvHqZvkx66e7IQxEBEVhcrxsSL65cbBzJnauSB5SXPdP
 f8nBXdkFPopeNIJqm31pT6ytLP35TPv9IMFpISXBud3ia7m74/X61n8giFBjqwMqNVo+d8V2rO7
 Yutn+1y2/KUB4Wg==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12adad cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=pzgzxY9CvAbbfEhA_1AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX8nDSmu5gsa3T
 FBa/yghk0FkkV8tkFSi0xbdUsv0Cv4OcLiyRJ9BbNaLnbpAkooIOv/6ACoZdGbw/pX/ax89I90G
 7sQeBllXag5pwdM4i1A1hJ3F4v31qD8=
X-Proofpoint-ORIG-GUID: Y2Ya4ziC20nPJhMKNglaet10R8KwzZHd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX9+54+DftxfLH
 oxe8Nn023UKfzVIsvCv9HIxH5GPRH4xSNhuZriTmnuRp3ofqvnoJ4vKG6D1PsIHnYkpNOkH5rJk
 wNpppRExkwzZNEIQb5OFsZMDFCg4whAQhrjblr90+ndGedClx0g+QR6l+s3d7yKz28HbBkL6nkR
 wJ14X4zDLWYR6/6W0smKvPiePVszKXuadT7HI62XICP+86iiU52TFIgJ8Q7Rs5LWlCdHCllUzM9
 rqXc8CdbedtqwFS9JKhtjZ15p255oApmowgTYR/rsfIgCtspqYTex0GW/nT+br3iSyxdhEEDhRm
 FEPE2aGHTswDlIV5yvUY6UvvESfAGso/Agd+KEsue/tB+r09QO+4zOFiY81NVS2dY1ACa4nB27b
 LeGm0mSmg90O0BHhq+m++teaM1uYLcI9r+GbNBvTWwdL10ccgl97PhdxpyMTFil9sLNHP6JGWhU
 jeOuW60QO7Bc4oHlt0g==
X-Proofpoint-GUID: W37TMj0-7FMYr4oEuVIUYQ0K7zFa77cz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048

From: Sven Schnelle <svens@linux.ibm.com>

Register KVM callbacks for host interrupt guest exits. If a host
interrupt happened during guest execution set the MODE to outside guets
mode.

Co-developed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
 arch/s390/kvm/arm64/arm.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index 547f77be7e3c..cc8453bd820c 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -6,6 +6,7 @@
 #include <linux/kvm.h>
 #include <linux/kvm_types.h>
 #include <linux/kvm_host.h>
+#include <linux/rcupdate.h>
 #include <linux/cleanup.h>
 #include <linux/fpu.h>
 #include <linux/bitfield.h>
@@ -425,6 +426,13 @@ int kvm_vm_ioctl_irq_line(struct kvm *kvm, struct kvm_irq_level *irq_level,
 	return -EINVAL;
 }
 
+static noinstr void kvm_sae_exit_handler(unsigned long v)
+{
+	struct kvm_vcpu *vcpu = (struct kvm_vcpu *)v;
+
+	WRITE_ONCE(vcpu->mode, OUTSIDE_GUEST_MODE);
+}
+
 static noinstr void arm_vcpu_enter_exit(struct kvm_sae_block *sae_block,
 					struct kvm_vcpu *vcpu)
 {
@@ -517,7 +525,8 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		vcpu->arch.ctxt.elr_el1 = _vcpu_read_sys_reg(vcpu, SYS_ELR_EL1);
 		vcpu->arch.ctxt.spsr_el1 = _vcpu_read_sys_reg(vcpu, SYS_SPSR_EL1);
 
-		vcpu->mode = OUTSIDE_GUEST_MODE;
+		if (vcpu->mode != OUTSIDE_GUEST_MODE)
+			kvm_sae_exit_handler((unsigned long)vcpu);
 		vcpu->stat.exits++;
 
 		local_irq_enable();
@@ -798,6 +807,13 @@ static bool __init machine_supports_arm64_kvm(void)
 	return true;
 }
 
+static void unregister_callbacks(void)
+{
+	kvm_s390_arm64_vcpu_exit = NULL;
+	/* wait for all possible users of the callback to quiesce */
+	synchronize_rcu();
+}
+
 static int __init kvm_s390_arm64_init(void)
 {
 	int ret;
@@ -813,11 +829,23 @@ static int __init kvm_s390_arm64_init(void)
 		return ret;
 	}
 
-	return kvm_init(sizeof(struct kvm_vcpu), 0, THIS_MODULE);
+	kvm_s390_arm64_vcpu_exit = kvm_sae_exit_handler;
+
+	/*
+	 *  kvm_init _must_ be the very last thing done, as this exposes
+	 * /dev/kvm_arm64 to userspace, i.e. all infrastructure must be setup!
+	 */
+	ret = kvm_init(sizeof(struct kvm_vcpu), 0, THIS_MODULE);
+	if (ret) {
+		unregister_callbacks();
+		return ret;
+	}
+	return 0;
 }
 
 static __exit void kvm_s390_arm64_exit(void)
 {
+	unregister_callbacks();
 	kvm_exit();
 }
 

-- 
2.55.0

