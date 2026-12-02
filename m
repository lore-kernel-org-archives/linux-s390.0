Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214343;
	b=TOijRiP23m+AGWbVMBYvv++6sbFwl7sxKmjKmeyUjloepnQQFtHruuGhx62ZWLC1QDoU
	 L4Lx756tCZbkTue9z7n3Q8aYNPqjgaEZm81GZmiM9fKDqPzMRXZx3E5HDx/k6snoZE8lL
	 BCZbnulO/OvmRPVLMIg8qI4/EKKnjpB08jDlMyzUV/PRuhmE+dq5StX8FLv61ZqnEeOVT
	 tocFzhuAXv/Cyl5FpD6N94uQOVyyKYGjIOYFGrCbv7rCzxxP+Gr2TDST2Zd/IYUfA6ccr
	 0ucXdlcmjLNnGVv4ZgLL/5Stx9Pl4E0xmrgQDxs9yzg7vS9ciFJd3/2cLaJ2bDorOsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Bbc00x/tVhs4jy2c2X2Qn6Y/l1ZtZ+Z/aeomh1M37g=;
	b=a2+6hlJDxV9+mV+FiMnMhB+hMFkuzX9DMxxqr7AItPWaYlVzAZGxgDdPsV2A3Kai4xLJ
	 XvSi4pes7sxhh2xFFfVVsIh9ePgOVUb+pUdIzgz+6CKw2HO+N5sB213um+0I7md1kktuR
	 T9b8uHBjFgCEUiJ5Qb1xIfwYUtswoWuvzYNw/Y4dIeOk82Aj9kwe9b/N8SNXDDOzSsD5M
	 wzZPzoD3sRAHv7FQ3tpOnnCVJTZH4d9E8TjhpN2mtci+TMR+GkR9byFXXtHEm3MdwInsb
	 3esKXQ2A6PwB8OewZ2m3foxu405FOcG91FxZrF7/n7QnR5Oc/gHYhm9uS2jdiDZW4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BTskXLXQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26641606A325;
	Wed,  2 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26641606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BTskXLXQ
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMBKu237728;
	Wed, 2 Dec 2026 12:25:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5Bbc00x/tVhs4jy2c
	2X2Qn6Y/l1ZtZ+Z/aeomh1M37g=; b=BTskXLXQL3cW6QJcK8zImwIoYAqxdH0o3
	LRUr4En4lvvMauALoKdM/JXKLirf5gGOginE1K30DBz9VsGno5xSczWPxwoHZ8l0
	bA3OJTuTmgtcx8xz5PXpl+p5CzCOkQNX40e9lZlEIqoNgu6pYNR+eBa6LqKTfjTW
	E0gvEc8Ss4PQyb/12p3zLRXq8LaZAKJ2TIYPaP8oVq28NitdoBD32lCKLSgPvWra
	6PSNHXufjlhRjo7eJnU9r5nySODiMo324qvDsp3VGNraQLxEv6pclIdg0auK2wAp
	lo9zJsWASiVClKi39UH/SMC/sNRaK55xCrb7opmtSF2wYLaOUf42g==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp61pf8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BdT9s3858579;
	Wed, 2 Dec 2026 12:25:26 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv3dx5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:25:26 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2CPPtY41157260
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 12:25:25 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5242558055;
	Wed,  2 Dec 2026 12:25:25 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D37A58054;
	Wed,  2 Dec 2026 12:25:23 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com.com (unknown [9.111.87.152])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 12:25:23 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 4/4] KVM: s390: Don't kick vcpus for floating IRQs that are no longer pending
Date: Wed,  2 Dec 2026 13:14:10 +0100
Message-ID: <20261202122437.289764-5-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202122437.289764-1-frankja@linux.ibm.com>
References: <20261202122437.289764-1-frankja@linux.ibm.com>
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
X-Proofpoint-GUID: gL4P1E_axfIF0zKwjZk3Fy4LU0GG6uHr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX/U3o8N8mbfr/
 IMG52PDvn8en1k67shmk6RrSfAXH40qgqtWQjmjWVbbVJrAD8lvPtumIv2mBddZ2mI9Kq1zAr7V
 0Z9JK7tU2vbmV7ipVi2rM+GOsoPe6lo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX5CWzjQo/PKve
 1QfAdtUiO/HRmjBDczUZPS24pflq45X4xQ//cqhwmfgvXRU+0ZZjmKWNP6FKlRMaq0TW2a9qjx7
 44gvPA7QgqYhTDuDNuEdeowfv2mx3BHoOnWsaNsz1wT9dsBrHkGikJEDknTJWNHPRj1VduYj5KQ
 aAPiZjeMAXaFkju3DaopA48gvo4xRYi26roSsrIy+Mou8NQPGvOFM/RuXSeOkV7seAo+hSx0J6o
 /JbVAgW1MxbRg7iI14MgTH/gsOR+EP2ntWaBOw4fwLSkaTcPFxJDlVfWtmzZ6/Pr/L/XEYOXSZN
 vKM1NyXLzvDrTtWnHnb0F70kdFIsfW8W5iW7jnXRlGRnWeVEDj+o7/c9eg9TvCu5WGtsYMxp5Qk
 dy3NRW6lMmCjCYhkfmrKH9G14sFBaosEKxyXJbyZemQ7LjyiGJvKt/umrzIF3ANVOBxgoSnf87O
 gIaOlCCD9a7SAnk/twg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b100e37 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=ZW_JrdWL-FowU0s9wrAA:9
X-Proofpoint-ORIG-GUID: gL4P1E_axfIF0zKwjZk3Fy4LU0GG6uHr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

From: Christian Borntraeger <borntraeger@linux.ibm.com>

kick_cpu_irq() searches for a vcpu that can take the injected floating
IRQ, starting with last_sleep_cpu, and, if it does not find one that
is suitable it wakes up all vcpus to avoid starvation.

For GISA interrupts, __inject_io() only sets the IPM bit and the
hardware may deliver the interrupt to a vcpu running in SIE before
kick_cpu_irq() looks at it. The IPM bit is then already clear, so
deliverable_irqs() returns 0 for every vcpu and all vcpus are woken up
for an interrupt that has already been delivered.

Whenever a candidate vcpu cannot take the IRQ, check whether the IRQ is
still pending for the VM at all and skip the kick if it is not. The
common case, where the last_sleep_cpu guess works, is not affected:
deliverable_irqs() has already looked at the pending IRQs then.

Measured with a 12 vcpu guest doing 4k random reads (4 jobs, iodepth
32) on a host NVMe attached as virtio-blk with 4 queues mapped to 2
iothreads, all QEMU threads pinned to vertical high/medium CPUs of a
shared LPAR (function profile via ftrace, so absolute times include
tracing overhead):

                                   before          after
  vcpu wakeups per kick            9.05            1.40
  kick_cpu_irq() avg               4.77us          0.41us
  eventfd_write() avg (irqfd)      3.67us          0.70us
  IOPS                             773k - 774k     806k - 809k
  host CPU per I/O                 7.7us           7.1 - 7.3us

virtio-net also shows benefit.

Fixes: 370b3a89cbd9 ("KVM: s390: Improve floating IRQ injection behavior")
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/s390/interrupt.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index 31a6074feffc..df0f89b33147 100644
--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -1963,6 +1963,17 @@ static void vcpu_intervention_kick(struct kvm_vcpu *vcpu, u64 type)
 	kvm_s390_vcpu_wakeup(vcpu);
 }
 
+/* Floating IRQs (including GISA IPM) pending for the VM */
+static unsigned long pending_float_irqs(struct kvm *kvm)
+{
+	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
+	unsigned long pending = kvm->arch.float_int.pending_irqs;
+
+	if (gi->origin)
+		pending |= (unsigned long)gisa_get_ipm(gi->origin) << IRQ_PEND_IO_ISC_7;
+	return pending & ~kvm->arch.float_int.masked_irqs;
+}
+
 static void kick_cpu_irq(struct kvm *kvm, u64 type, u64 parm)
 {
 	struct kvm_vcpu *dst_vcpu;
@@ -1981,6 +1992,9 @@ static void kick_cpu_irq(struct kvm *kvm, u64 type, u64 parm)
 		if (!is_vcpu_stopped(dst_vcpu) &&
 		    deliverable_irqs(dst_vcpu) & irq_pend_mask)
 			break;
+		/* IRQ already delivered (e.g. via GISA), nobody to kick */
+		if (!(pending_float_irqs(kvm) & irq_pend_mask))
+			return;
 		/* avoid endless loops if all vcpus are stopped */
 		if (nr_tries++ >= online_vcpus) {
 			dst_vcpu = NULL;
-- 
2.56.1

