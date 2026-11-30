Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030241;
	b=QeP1SuzyEr1x0X1SduXUZAQflbM4wTPOEC5KVKgV+gEAS1858Ezsb0IAijI+PTvQXl66
	 aplci6FWXqbRELjY1/5AyD2pAsYTMLQWiR0EUw+mUnK/SYHcUXL2L3qM3zzBUmVw66Mkk
	 DC0l484tgtFGHWXCaj5JmyI9q6lVFJzFsdGVGpyrbrmaSjJVCcSHbQ3mmJCr39ctB9soV
	 moyo0srviEg4ZW1mrXcv5ypeDp/SUkgo7V3JaXcx6e7OVgC8XqdvqDEwuZOCe8e1EvGJ+
	 MBnlAx/k9KTqhrWvPR1ybmGm0il0PczHciLlBt8XUF8hV+sMLsBQDlWS/6aULp44rHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B9rkpAnSZMPFffdmS32MQ2vuoJcQsr4fW3C1nP8erBA=;
	b=rWDdHfxZyJrj5CGm2xsgYijXHaXYg99IOMP+PbwDCQe1PYp9KF/pQfpIqyOyzAm3jP57
	 tIau5XMqEEdgZBq0cE4TT3MQwNLBOG6J9SsySWJIDcljBv185f7m7H1jsE4oocRmEiYVr
	 YeBfAawrSfvs3gkME3+8W40NXg3eEkJNINmedWLK/bMlFLiuPS39GjEFJ83Co9jqMKab/
	 D2VDLwINAVRgwEfd1M0jEx5MAJoHzHerI/Kv2tREshvf3VWxK0JEWRMkpWEYZWWM/WCjK
	 Tz/D9Fd/OTks69c9CvmE533eknCXEfs8ylyWhblGMiHD9DFlzjuGIiZ1gTiBOulGcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="GB5INE/Z";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E358606A31C;
	Mon, 30 Nov 2026 09:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E358606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GB5INE/Z
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Yomx2322952;
	Mon, 30 Nov 2026 09:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=B9rkpAnSZMPFffdmS32MQ2vuoJcQsr4fW3C1nP8er
	BA=; b=GB5INE/ZGrfT+8ITeI0l+Kz+4GAsY5bwEMg4qdx0gSjvnArWZaV5BdviT
	C1gOPtPAzw1CkETc7tYrX4d+c6M+DtJodkpsl+Hjz8K5DN3G76VmgDo0GJOS0JBG
	30NcNtUC1MYx8zIwT0N83BhEryZCMoGHadoOHH5DIGEOEqG0TUCot3T8XZzsH8Js
	RoNRprKXV3+KpzSEMrDSVbNw1K7mfQEqJVejNNbueXSwKFbpbN+1EwsTUVqmOqIK
	7Pi4d85/RB+KakhGssZyN4T/MvcB9QuNqWSX3NYuBBF/RnCt/dq+RMmgNPr2Bysv
	bV7moNnGLwmFaaoRnECSCFlB04LmA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5q21y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:17:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Jib23655178;
	Mon, 30 Nov 2026 09:17:08 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s4fnc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:17:08 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU9H7vk19399402
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 09:17:08 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE08C58059;
	Mon, 30 Nov 2026 09:17:07 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B92C958058;
	Mon, 30 Nov 2026 09:17:05 +0000 (GMT)
Received: from li-d98989cc-2c66-11b2-a85c-93ab83b7dd53.ehn-de.ibm.com (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 09:17:05 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        David Hildenbrand <david@redhat.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org
Subject: [PATCH] KVM: s390: Don't kick vcpus for floating IRQs that are no longer pending
Date: Mon, 30 Nov 2026 10:17:04 +0100
Message-ID: <20261130091704.1566209-1-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-GUID: v6izP4Yya6RsKg14sQFs66fELrkQbkZ7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX+DLfZgVKhjpm
 pwyXc9r0KD+EY1dbDFOMH9SgYXjRIOA8yfcRGX1HjDe4r/H5eT9Pe1d91a0jLBCP892MO6g83fI
 P1TKxm7pUhM6KxVucsMlyKk9C4fDs00=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX3hiTw7Ot8wFt
 ua22NuIanJ+F12aUMZ61LXmAf3IbSdYYc9c3Sovg8kgvi21G4QyZSI0vzZGa75ZMwiXtPj2zNsu
 QBSIGbJmBvzc5aYWoSR91g13iyLyt7BSUOYVXhs17ePcRgiw6J7w+tPNTN/yFHwj06PcEaS8Dpl
 0b2LNPIbn6391JDxluZQJldOCYZ2jmE7zDr4LqT5dGysbGNc7itY9zHIuD6sRItTf/CCPR+Qi9Z
 hlkdInRBgzk5LlWNQAe9N8zx2uTg7ct2/Rs3oi452LdG4QBqrgV0t+6DCcFd5N1+TgkO5Nv8PRs
 9LzPtNQFIurUCvNZS4e4AvUeZmkeRpjRfTmlXxpZZ24W4IEzwCUxqYtsj6mQ8A2yNo1f1fBQQCV
 8qGmJJ0ngcpDxW5dF0Yoyj3oSk/O+Gs6c+kmOLWBVHCTCnxiUuEhyBLs8hn7YRtgyvypVc3Fhzg
 nmqJGh2qU1NOUGR4huA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0d3f15 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=AFoWG6DqYG5zgwd3J9IA:9
X-Proofpoint-ORIG-GUID: v6izP4Yya6RsKg14sQFs66fELrkQbkZ7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300036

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

---
 arch/s390/kvm/s390/interrupt.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index 31a6074feffcb..df0f89b33147a 100644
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

