Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644266;
	b=bvjAGRf79FCIoSxx66lIv01b8GYLJr4W3qhswQisirK/wC7iMeYJFgkYCiJT2fiWRD98
	 Pbzv687pvFkZUOxLSTsc91Wl64H4fuS+y+TewTS6rqJL3plx3BO6o9bYbwsGFXCwnccu6
	 NPizmR1ZabtlDnjEvLsBadyCQRtvNf9vJyRJntgPONLYnF++xsAx3WnDjmsux1jR5A1IU
	 jRqPTdxEi5GgTOpX73yWY4Ch5s09fZ/A4RaTVobD/thVThDpwcTi+K8Ef9CnoZkMBL58k
	 xQU2VTmLlWibA7/g3/6HujTsWQgQf+LG1x+EPdQpxHuOhH093gQDKZ3t0hfMfqXh7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/r9jUB/57txcMXQtB/BO6nKrFxOb9sj5vf9fq2M64Zc=;
	b=fieK/7I9drTErRSZtAZ3vRP/uct0IXVW2H4EnNIuPnADomWeGQF1zud4E1tJfHqojnBd
	 n3yI+DTFjRAmEscHAodQHznmhmbD62iWu1Z7yD0r3PloYF6+VgHmSERPBqJx/PvARV2Bx
	 CpSvWbRQc+ntpUIE6RmLGvsfMFMmK8x3MoTptmnkeSA7ZomIU/zjpzmTqhf0MyCL+ih9s
	 mlyoAo53EB7nNPQPH6YSu8/NTP86yBKV/+F5ltMAasGA7z9VTwVjK+ACJhUTIR5LHxtIo
	 tZIpyQHCQLfYcZa+QNdfiR5KV5hnifElTmwnVt08r05iEPL5GqB3DarXkVS3P8+r6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C17W+Sln;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92795606A31F;
	Mon,  7 Dec 2026 11:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92795606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C17W+Sln
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUDfI1924292;
	Mon, 7 Dec 2026 11:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/r9jUB
	/57txcMXQtB/BO6nKrFxOb9sj5vf9fq2M64Zc=; b=C17W+SlnsYlndVCL3hr7yG
	S//hYwM0T4+V+Cjroouy/GdCwp+eBjnWVL3zicUduqrHg7Dip74uCdEw059/motU
	i3d429SX6Vsbx6NXHFVdvaC55e/tDvwmg/pKVhLyfev9+FpLqMgArTFR9hRcwmRk
	MVaFtY1enRD9NmtlN+FYkmEq5okRaZkkP+5NWlyp5loLnPMbi1TSpLVH/SwreIQX
	EKOWrPzrmUV/i1/cguqQXgwvCXjegxp/nEEZr1W9pEny9BL+1ip1reDFqNA5h4qO
	6NoisTd2UfWQFaVIiyumKhkhatvS436cPKcAr7xKnMtMMQscF4ibpKr+DqK8LUuA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3rf1u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:51:01 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYS3N1642077;
	Mon, 7 Dec 2026 11:51:00 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavn0a5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:51:00 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Boxmt30409278
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:50:59 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6C1B05805A;
	Mon,  7 Dec 2026 11:50:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F0FE58056;
	Mon,  7 Dec 2026 11:50:57 +0000 (GMT)
Received: from li-d98989cc-2c66-11b2-a85c-93ab83b7dd53.ehn-de.ibm.com (unknown [9.68.16.159])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:50:57 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, linux-s390@vger.kernel.org,
        Thanos Makatos <thanos.makatos@nutanix.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Halil Pasic <pasic@linux.ibm.com>
Subject: [PATCH 2/2] KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390
Date: Mon,  7 Dec 2026 12:50:49 +0100
Message-ID: <20261207115051.152083-3-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115051.152083-1-borntraeger@linux.ibm.com>
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX5G88TQxbIXb6
 PoiABzpZMeishddQKIX8vA3FgVMGlmrZ7aFRvPyy5WrQTu2Z7a4QFObBb3nkvSglSd+FSSMIrc3
 cuLXzhQDUUtu+WVfuc1kSU3lBuyQ4QcPhp77V1ZTH/myG4oGRXE5OYHqPuf+4qpffk6OM/ng5go
 bQM64eEUI0dLPAgGKkDiiziFAjNoR5AcaOI5+BtsezkmFSVOtS/GbjlftHbpBEjsRD0ubHjENh8
 LNoahH0knpj9D4He48YFaOtMhlYvfUGXocJ5hQFOueAet8Ok9ogx4/asEw1v4F+LEHKj4FLp5qt
 n5AXaHb+6VHS/JUpYnlxTPJ8TYvb5WMkjUx0eQaJA9y0+VI5DszTQ3ho206jwuNgLf5Db47gIY1
 lgTkVco3YB/pb9kJE91lYYzwycbu/h4mBnJgUsLGvevqWnLLxf/5oLRvoUzdoN/ZpZ0V4sJAuU2
 i1O9NcBFO+Jq8fSlOmA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX3viqDosJRrcA
 BJYzkpnOeg6FUJbLEAKU8xUyA7AQnzYr4whK9nfY20OX1NWcbehHSRED8+yNr4VhA8+YscF1L+C
 t2yE5EPPlHVCQ4nZ7Vl2eU05T9B09co=
X-Proofpoint-GUID: rdWRkos7UhmPbGa4hR-TjUOD9ODONvxE
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b169da6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=64Cc0HZtAAAA:8
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=juqgUWPOgo_194P63pwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: n-4B22EMqBjVa9fhiWVICHEaVXWtWCjL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

s390 has no MMIO: a guest store to a GPA without a memslot results in an
addressing exception for the guest and never reaches KVM_MMIO_BUS, so
ioeventfd_posted_write_test fails on s390 at the first write:

  ==== Test Assertion Failure ====
    ioeventfd_posted_write_test.c:28: exit_reason == (2)
    test_post_write_width at ioeventfd_posted_write_test.c:156
    Wanted KVM exit reason: 2 (IO), got: 13 (S390_SIEIC)

On s390, ioeventfds are triggered via KVM_VIRTIO_CCW_NOTIFY_BUS by the
virtio-ccw notification hypercall (DIAGNOSE 0x500, subcode 3), with the
subchannel id in gpr 2 as address and the 8-byte value from gpr 3 (the
virtqueue index) as data.  That is the path QEMU uses for virtio-ccw
ioeventfds, so test KVM_IOEVENTFD_FLAG_POST_WRITE through it:

- add guest_io_write(), setup_io() and assert_unclaimed_io_write()
  helpers: MMIO store, virt_map() and KVM_EXIT_MMIO everywhere else;
  DIAGNOSE 0x500, KVM_CAP_S390_CSS_SUPPORT and a DIAGNOSE intercept to
  userspace on s390
- register the ioeventfds with KVM_IOEVENTFD_FLAG_VIRTIO_CCW_NOTIFY and
  the subchannel id as address on s390
- use an 8-byte value type on s390, as DIAGNOSE 0x500 always writes
  8 bytes, and run only the 8-byte width test there

No change in what is tested on the other architectures.
Testcase generated by LLM.

Fixes: 31b309f57767 ("KVM: selftests: Add testcases for ioeventfd posted writes")
Cc: Thanos Makatos <thanos.makatos@nutanix.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 .../kvm/ioeventfd_posted_write_test.c         | 192 ++++++++++++------
 1 file changed, 134 insertions(+), 58 deletions(-)

diff --git a/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c b/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
index c7733a9a83b9b..39702dec4d0dc 100644
--- a/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
+++ b/tools/testing/selftests/kvm/ioeventfd_posted_write_test.c
@@ -13,6 +13,10 @@
 #include "processor.h"
 #include "ucall_common.h"
 
+#ifdef __s390x__
+#include <asm/virtio-ccw.h>
+#endif
+
 #define MMIO_GPA	(1UL << 30)
 #define PIO_PORT	0xe000
 #define TEST_VAL	0xDEADBEEFCAFEFEEDULL
@@ -20,6 +24,79 @@
 #define NOMATCH_VAL	(MATCH_VAL + 1)
 #define POISON_VAL	0xFFFFFFFFU
 
+#ifdef __s390x__
+/*
+ * s390 has no MMIO.  ioeventfds are triggered by virtio-ccw notifications,
+ * i.e. DIAGNOSE 0x500 with the subchannel id in gpr 2 as address and the
+ * 8-byte value in gpr 3 (the virtqueue index for virtio-ccw) as data.
+ */
+#define IO_ADDR		0x00010000UL	/* subchannel id 0.0.0000 */
+#define IO_FLAGS	KVM_IOEVENTFD_FLAG_VIRTIO_CCW_NOTIFY
+typedef uint64_t io_val_t;
+
+static inline void guest_io_write(uint64_t val)
+{
+	register unsigned long r1 asm("1") = KVM_S390_VIRTIO_CCW_NOTIFY;
+	register unsigned long r2 asm("2") = IO_ADDR;
+	register unsigned long r3 asm("3") = val;
+	register unsigned long r4 asm("4") = 0;	/* cookie */
+
+	asm volatile("diag 2,4,0x500"
+		     : "+d" (r2)
+		     : "d" (r1), "d" (r3), "d" (r4)
+		     : "memory", "cc");
+}
+
+static void setup_io(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+{
+	/* DIAGNOSE 0x500 is only handled in the kernel with CSS support. */
+	vcpu_enable_cap(vcpu, KVM_CAP_S390_CSS_SUPPORT, 0);
+}
+
+/* A write no ioeventfd claimed exits to userspace as DIAGNOSE intercept. */
+static void assert_unclaimed_io_write(struct kvm_vcpu *vcpu)
+{
+	struct kvm_run *run = vcpu->run;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_S390_SIEIC);
+	TEST_ASSERT(run->s390_sieic.icptcode == 4 &&
+		    run->s390_sieic.ipa == 0x8324 &&
+		    (run->s390_sieic.ipb >> 16) == 0x500,
+		    "expected DIAG 0x500 intercept, got icptcode %u ipa 0x%x ipb 0x%x",
+		    run->s390_sieic.icptcode, run->s390_sieic.ipa,
+		    run->s390_sieic.ipb);
+	TEST_ASSERT(run->s.regs.gprs[2] == IO_ADDR,
+		    "expected subchannel id 0x%lx, got 0x%llx",
+		    IO_ADDR, run->s.regs.gprs[2]);
+}
+#else
+#define IO_ADDR		MMIO_GPA
+#define IO_FLAGS	0
+typedef uint32_t io_val_t;
+
+static inline void guest_io_write(uint32_t val)
+{
+	*(volatile uint32_t *)MMIO_GPA = val;
+}
+
+static void setup_io(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+{
+	virt_map(vm, MMIO_GPA, MMIO_GPA, 1);
+}
+
+/* A write no ioeventfd claimed exits to userspace as MMIO exit. */
+static void assert_unclaimed_io_write(struct kvm_vcpu *vcpu)
+{
+	struct kvm_run *run = vcpu->run;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
+	TEST_ASSERT(run->mmio.is_write, "expected MMIO write");
+	TEST_ASSERT(run->mmio.phys_addr == MMIO_GPA,
+		    "expected MMIO at 0x%lx, got 0x%llx",
+		    MMIO_GPA, run->mmio.phys_addr);
+}
+#endif
+
 static void assert_ucall(struct kvm_vcpu *vcpu, uint64_t expected_cmd,
                          uint64_t expected_stage)
 {
@@ -113,10 +190,19 @@ static void guest_code_w##suffix(void) {         \
 	GUEST_DONE();                                \
 }
 
+#ifdef __s390x__
+/* DIAGNOSE 0x500 always passes 8 bytes. */
+static void guest_code_w8(void)
+{
+	guest_io_write(TEST_VAL);
+	GUEST_DONE();
+}
+#else
 DEFINE_GUEST_WRITE_FN(1, uint8_t)
 DEFINE_GUEST_WRITE_FN(2, uint16_t)
 DEFINE_GUEST_WRITE_FN(4, uint32_t)
 DEFINE_GUEST_WRITE_FN(8, uint64_t)
+#endif
 
 /*
  * Verify that ioeventfd_write copies exactly @width bytes to post_addr for
@@ -137,15 +223,15 @@ static void test_post_write_width(int width, void (*guest_fn)(void))
 	expected = 0;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_fn);
-	virt_map(vm, MMIO_GPA, MMIO_GPA, 1);
+	setup_io(vm, vcpu);
 
 	fd = kvm_new_eventfd();
 
 	ioeventfd = (struct kvm_ioeventfd) {
-		.addr = MMIO_GPA,
+		.addr = IO_ADDR,
 		.len = width,
 		.fd = fd,
-		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE,
+		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE | IO_FLAGS,
 		.post_addr = (u64)&actual,
 	};
 
@@ -168,9 +254,9 @@ static void test_post_write_width(int width, void (*guest_fn)(void))
 
 static void guest_code_datamatch(void)
 {
-	*(volatile uint32_t *)MMIO_GPA = MATCH_VAL;
+	guest_io_write(MATCH_VAL);
 	GUEST_SYNC(1);
-	*(volatile uint32_t *)MMIO_GPA = NOMATCH_VAL;
+	guest_io_write(NOMATCH_VAL);
 	GUEST_SYNC(2);
 	GUEST_DONE();
 }
@@ -179,35 +265,33 @@ static void guest_code_datamatch(void)
  * Test the interaction between DATAMATCH and POST_WRITE.  When both flags are
  * set, ioeventfd_write should only fire (signal eventfd + copy value) when the
  * written value matches datamatch.  A non-matching write must leave the eventfd
- * unsignaled and post_addr untouched, and fall through to KVM_EXIT_MMIO.
+ * unsignaled and post_addr untouched, and exit to userspace instead.
  */
 static void test_post_write_datamatch(void)
 {
 	struct kvm_ioeventfd ioeventfd;
 	struct kvm_vcpu *vcpu;
-	struct kvm_run *run;
 	struct kvm_vm *vm;
 	struct pollfd pfd;
 	uint64_t count;
-	uint32_t actual;
+	io_val_t actual;
 	int fd, ret;
 
 	actual = POISON_VAL;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code_datamatch);
-	virt_map(vm, MMIO_GPA, MMIO_GPA, 1);
-	run = vcpu->run;
+	setup_io(vm, vcpu);
 
 	fd = kvm_new_eventfd();
 	pfd = (struct pollfd){ .fd = fd, .events = POLLIN };
 
 	ioeventfd = (struct kvm_ioeventfd) {
 		.datamatch = MATCH_VAL,
-		.addr = MMIO_GPA,
-		.len = 4,
+		.addr = IO_ADDR,
+		.len = sizeof(io_val_t),
 		.fd = fd,
 		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE |
-			 KVM_IOEVENTFD_FLAG_DATAMATCH,
+			 KVM_IOEVENTFD_FLAG_DATAMATCH | IO_FLAGS,
 		.post_addr = (u64)&actual,
 	};
 
@@ -228,22 +312,18 @@ static void test_post_write_datamatch(void)
 
 	/*
 	 * Guest writes NOMATCH_VAL → ioeventfd_in_range() returns false, bus
-	 * returns -EOPNOTSUPP → KVM_EXIT_MMIO to userspace.
+	 * returns -EOPNOTSUPP → exit to userspace.
 	 */
 	vcpu_run(vcpu);
-	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
-	TEST_ASSERT(run->mmio.is_write, "expected MMIO write");
-	TEST_ASSERT(run->mmio.phys_addr == MMIO_GPA,
-	            "expected MMIO at 0x%lx, got 0x%llx",
-	            MMIO_GPA, run->mmio.phys_addr);
+	assert_unclaimed_io_write(vcpu);
 
-	/* Re-enter: KVM completes the MMIO, guest runs to GUEST_SYNC(2). */
+	/* Re-enter: the guest runs to GUEST_SYNC(2). */
 	vcpu_run(vcpu);
 	assert_ucall(vcpu, UCALL_SYNC, 2);
 
 	TEST_ASSERT(poll(&pfd, 1, 0) == 0,
 	            "eventfd should not be signaled after non-matching write");
-	TEST_ASSERT_EQ(actual, (uint32_t)POISON_VAL);
+	TEST_ASSERT_EQ(actual, (io_val_t)POISON_VAL);
 
 	vcpu_run(vcpu);
 	assert_ucall(vcpu, UCALL_DONE, 0);
@@ -254,45 +334,45 @@ static void test_post_write_datamatch(void)
 
 static void guest_code_multi(void)
 {
-	*(volatile uint32_t *)MMIO_GPA = 0x11111111;
+	guest_io_write(0x11111111);
 	GUEST_SYNC(1);
-	*(volatile uint32_t *)MMIO_GPA = 0x22222222;
+	guest_io_write(0x22222222);
 	GUEST_SYNC(2);
-	*(volatile uint32_t *)MMIO_GPA = 0x33333333;
+	guest_io_write(0x33333333);
 	GUEST_SYNC(3);
 	GUEST_DONE();
 }
 
 /*
- * Verify that post_addr is updated on every MMIO write, not just the first.
+ * Verify that post_addr is updated on every write, not just the first.
  * The guest writes three distinct values in sequence; the host checks after
  * each one that post_addr holds the latest value and the eventfd is signaled
  * each time.
  */
 static void test_post_write_multi(void)
 {
-	static const uint32_t expected[] = {
+	static const io_val_t expected[] = {
 		0x11111111, 0x22222222, 0x33333333,
 	};
 	struct kvm_ioeventfd ioeventfd;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	uint64_t count;
-	uint32_t actual;
+	io_val_t actual;
 	int fd, ret, i;
 
 	actual = POISON_VAL;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code_multi);
-	virt_map(vm, MMIO_GPA, MMIO_GPA, 1);
+	setup_io(vm, vcpu);
 
 	fd = kvm_new_eventfd();
 
 	ioeventfd = (struct kvm_ioeventfd) {
-		.addr = MMIO_GPA,
-		.len = 4,
+		.addr = IO_ADDR,
+		.len = sizeof(io_val_t),
 		.fd = fd,
-		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE,
+		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE | IO_FLAGS,
 		.post_addr = (u64)&actual,
 	};
 
@@ -316,15 +396,15 @@ static void test_post_write_multi(void)
 
 static void guest_code_multi_nosync(void)
 {
-	*(volatile uint32_t *)MMIO_GPA = 0x11111111;
-	*(volatile uint32_t *)MMIO_GPA = 0x22222222;
-	*(volatile uint32_t *)MMIO_GPA = 0x33333333;
+	guest_io_write(0x11111111);
+	guest_io_write(0x22222222);
+	guest_io_write(0x33333333);
 	GUEST_DONE();
 }
 
 /*
  * Variant of the multi-write test where the guest performs three consecutive
- * MMIO writes with no GUEST_SYNC in between.  All three are handled in-kernel
+ * writes with no GUEST_SYNC in between.  All three are handled in-kernel
  * by ioeventfd before the vCPU exits at GUEST_DONE.  Verify that:
  *   - post_addr reflects the last written value (0x33333333).
  *   - A single eventfd read() returns a counter of 3 (one signal per write).
@@ -335,21 +415,21 @@ static void test_post_write_multi_nosync(void)
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	uint64_t count;
-	uint32_t actual;
+	io_val_t actual;
 	int fd, ret;
 
 	actual = POISON_VAL;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code_multi_nosync);
-	virt_map(vm, MMIO_GPA, MMIO_GPA, 1);
+	setup_io(vm, vcpu);
 
 	fd = kvm_new_eventfd();
 
 	ioeventfd = (struct kvm_ioeventfd) {
-		.addr = MMIO_GPA,
-		.len = 4,
+		.addr = IO_ADDR,
+		.len = sizeof(io_val_t),
 		.fd = fd,
-		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE,
+		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE | IO_FLAGS,
 		.post_addr = (u64)&actual,
 	};
 
@@ -363,7 +443,7 @@ static void test_post_write_multi_nosync(void)
 	TEST_ASSERT(ret == sizeof(count),
 		    "eventfd read failed: ret=%d errno=%d", ret, errno);
 	TEST_ASSERT_EQ(count, (uint64_t)3);
-	TEST_ASSERT_EQ(actual, (uint32_t)0x33333333);
+	TEST_ASSERT_EQ(actual, (io_val_t)0x33333333);
 
 	close(fd);
 	kvm_vm_free(vm);
@@ -371,9 +451,9 @@ static void test_post_write_multi_nosync(void)
 
 static void guest_code_deassign(void)
 {
-	*(volatile uint32_t *)MMIO_GPA = MATCH_VAL;
+	guest_io_write(MATCH_VAL);
 	GUEST_SYNC(1);
-	*(volatile uint32_t *)MMIO_GPA = MATCH_VAL;
+	guest_io_write(MATCH_VAL);
 	GUEST_DONE();
 }
 
@@ -385,27 +465,25 @@ static void test_post_write_deassign(void)
 {
 	struct kvm_ioeventfd ioeventfd;
 	struct kvm_vcpu *vcpu;
-	struct kvm_run *run;
 	struct kvm_vm *vm;
 	struct pollfd pfd;
 	uint64_t count;
-	uint32_t actual;
+	io_val_t actual;
 	int fd, ret;
 
 	actual = POISON_VAL;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code_deassign);
-	virt_map(vm, MMIO_GPA, MMIO_GPA, 1);
-	run = vcpu->run;
+	setup_io(vm, vcpu);
 
 	fd = kvm_new_eventfd();
 	pfd = (struct pollfd){ .fd = fd, .events = POLLIN };
 
 	ioeventfd = (struct kvm_ioeventfd) {
-		.addr = MMIO_GPA,
-		.len = 4,
+		.addr = IO_ADDR,
+		.len = sizeof(io_val_t),
 		.fd = fd,
-		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE,
+		.flags = KVM_IOEVENTFD_FLAG_POST_WRITE | IO_FLAGS,
 		.post_addr = (u64)&actual,
 	};
 
@@ -430,22 +508,18 @@ static void test_post_write_deassign(void)
 
 	/*
 	 * Guest writes MATCH_VAL again → no handler on the bus →
-	 * KVM_EXIT_MMIO to userspace.
+	 * exit to userspace.
 	 */
 	vcpu_run(vcpu);
-	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
-	TEST_ASSERT(run->mmio.is_write, "expected MMIO write");
-	TEST_ASSERT(run->mmio.phys_addr == MMIO_GPA,
-	            "expected MMIO at 0x%lx, got 0x%llx",
-	            MMIO_GPA, run->mmio.phys_addr);
+	assert_unclaimed_io_write(vcpu);
 
-	/* Re-enter: KVM completes MMIO, guest runs to GUEST_DONE. */
+	/* Re-enter: the guest runs to GUEST_DONE. */
 	vcpu_run(vcpu);
 	assert_ucall(vcpu, UCALL_DONE, 0);
 
 	TEST_ASSERT(poll(&pfd, 1, 0) == 0,
 		    "eventfd should not be signaled after deassign");
-	TEST_ASSERT_EQ(actual, (uint32_t)POISON_VAL);
+	TEST_ASSERT_EQ(actual, (io_val_t)POISON_VAL);
 
 	close(fd);
 	kvm_vm_free(vm);
@@ -596,9 +670,11 @@ int main(void)
 
 	test_post_write_negative();
 
+#ifndef __s390x__
 	test_post_write_width(1, guest_code_w1);
 	test_post_write_width(2, guest_code_w2);
 	test_post_write_width(4, guest_code_w4);
+#endif
 	test_post_write_width(8, guest_code_w8);
 
 	test_post_write_datamatch();
-- 
2.56.1

