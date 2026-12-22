Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959845;
	b=v6DELNul7nOOj1biFwdDqvUmIOdlqzeRdOXd9n7uB5MYyVPluzzoqg1Vl317svUBy1ag
	 +QMJaY+Y4QMckGzKTUzzDQUZrUG/5KF3aS/eMJcl3idV1t7iXxT7uMcgrFFoS1xevjK5w
	 JDRigw8gqD8NzelVmOaEgVs7fai9aewQXRbVSJE0r5vM48lvVEzVQ7HNjWUAzpyVWbL03
	 BZ6CXiXSUKRT+DZKI72xE/4An0cdzqOj9WX4nyvjL4UKmI4Tr3RA8Onw9ldyUId7Q1q6r
	 UZhycjGqGFYhc9lK9yjXVXjnvK5FDZUVapyqyeTXZujqNQxwT1nBXUi6JfomuULMv0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959845;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PzLNU2oRs3wcp7omdLafPIqQCc1msYeEgnTsN0WDFSg=;
	b=JNu4Va0oLt9iJlIUS7H6cQJY1QGcbYcYlbbJ7lXxYwimWEIyRwTZBNvuGGLgvCOB/zC9
	 QEYXzbwA9d6yZ5D3FgQbuCA9NEiVpGzhGJMo8Th3e3JJi16XrvGGiXkl5C+psRyabIgPz
	 5Zaggp2mwM/j/pYKoTJDPJgaQ44fnI7g1GMaxjLU+NW7iMUnu1iCCsfp/34em3xGTP9Pw
	 tBtrjsjyyu/ow9JtRUYxSvSU8XWHMrRoGBbXX6Uqe2myg0URJV1PrkMsPrzP/HAXmPqoa
	 uDJbRp4eMvj3v9MWZBnVizdss1V2V4i7EqAi3zt/aeoY5jgC6GPVwgtjo631Id96iXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEPz3tp4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D214606A33E;
	Tue, 22 Dec 2026 17:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEPz3tp4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797959845;
	b=OfEmcWfvjTmCU2ENx7pytCkx0+6KBgFI948yo4QcYbLqaE0WQFJP1heVA+xbvBiRvcHx
	 EAz+eQ8hsC2ioeREb642RaYUr/yslrfQ41RpkJrH7hbfMm4l2oPybdR56JDGDHa1UxGAq
	 aLlJxqgsRFuv4ezhYtw5RaRkipsSZA4nSJN43ssM2EwTw3bhptcERutlgxr0OksNY6gA9
	 EtSzyVVB59JWe0zOpnNh50g9ppHHEwRYvkkhxK9j4TDzoc67eF74T50AgvmMbz9iWC/m7
	 EPpTTKfKqKFfZ0tkaK2sHmIfykgvdaPqeijW2AscUOfJflVG/7SC+QTW63QdgQ/nZoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797959845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PzLNU2oRs3wcp7omdLafPIqQCc1msYeEgnTsN0WDFSg=;
	b=GGpMfHVsmG5DsJGxUQYk8HpCp7YUPcuZrP7hCGv45CrjLdykrzRj+/uYlLsTZeemPzdg
	 GeLxUj+JyR1Adeq6sinIvLHi3xH1Rv0ZORydel3iKW/4Pv4bGLDwsW3fuLvsxEldECjjz
	 73IpNhr89gbpEwXkC2/Yi3CaWYhhL/UQeWCgJAp8mxWj4BirxHczMahULFaqRQIIybGr3
	 diExmCMg6bahHMkZ5WKDIxO1RRnJznSrwCbMh7H2KH1U12iry3QqRDnZkmVLIUwtEjUs4
	 8ErhA6sUL+fsX/43rvlxkAPtkfpyoRhRBz4eUopHW6pHlZstaeOJLaH7l63YWYSTbTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F5581F000DD;
	Tue, 22 Dec 2026 17:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959845;
	bh=PzLNU2oRs3wcp7omdLafPIqQCc1msYeEgnTsN0WDFSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nEPz3tp4tVhAbd6aKECgroO7kQDHjHDC4BO3II/9BhU843aT0Sogjjhw8AoUba+4Y
	 k4zckNj9K446jB6Wyc5Rpmk0gV3tbliTVVpMoP0UvtcCSnS8rfhCMEn0CuZ2F1oDKk
	 bh30+Fs11nq2EpI7A45hS469Y2DJLRIh2sUgIbrBNX8Wqs6K0EIDBnPBz/JIjMRIzf
	 0oz0hQa1Da2oLIMDuRYzK1osythrVl7zsKRxpS8u2OUM6IM0JNl3VpF8/A9nJlYn1q
	 xTshPS1M85HbhpGDkGpmpur0lFfTS5MDG/pwAFID+WNU6W+DBqOyGulS4XJ7egJ0mW
	 0NiCAzMFNx9nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEFE456A1E;
	Tue, 22 Dec 2026 17:17:23 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 02:17:25 +0900
Subject: [PATCH 3/3] KVM: selftests: Verify the access type of faults
 handled by async #PF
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
Message-Id: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
In-Reply-To: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Janosch Frank <frankja@linux.ibm.com>, 
 Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>, 
 Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Heiko Carstens <hca@linux.ibm.com>, 
 Vasily Gorbik <gor@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>, 
 Nina Schoetterl-Glausch <nsg@linux.ibm.com>, 
 Douglas Freimuth <freimuth@linux.ibm.com>, 
 Marcelo Tosatti <mtosatti@redhat.com>, Avi Kivity <avi@redhat.com>, 
 Dominik Dingel <dingel@linux.vnet.ibm.com>, kvm@vger.kernel.org, 
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vivek Goyal <vgoyal@redhat.com>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797959842; l=4767;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=hqSAj7e0jWKWrEoDHn0IF6BK6+WnHyWSPCKGEl2VNqQ=;
 b=+ZDMOcSG8Ii9rz4EY1LfjYtgNQAusTFobrHv+xN9WU8kyP5Ea0qkVgmYFQL7s+J5QXlNVocMB
 5aLKi93+Gf9DRsrD0KTuS7NTfquqZfXA9yHJZpCdcu/0hpMT/shc/2z
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Add an x86 test in which the guest reads one page and writes another. Both
are registered with userfaultfd, so KVM can't resolve the faults without
waiting and hands them to the async #PF worker.

Assert that a task other than the vCPU triggers each userfault, and that
it is a write fault only if the guest wrote.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/async_pf_access_test.c       | 112 +++++++++++++++++++++
 2 files changed, 113 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..4105746f69df 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -75,6 +75,7 @@ TEST_GEN_PROGS_COMMON += vm_types_test
 
 # Compiled test targets
 TEST_GEN_PROGS_x86 = $(TEST_GEN_PROGS_COMMON)
+TEST_GEN_PROGS_x86 += x86/async_pf_access_test
 TEST_GEN_PROGS_x86 += x86/cpuid_test
 TEST_GEN_PROGS_x86 += x86/cr4_cpuid_sync_test
 TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
diff --git a/tools/testing/selftests/kvm/x86/async_pf_access_test.c b/tools/testing/selftests/kvm/x86/async_pf_access_test.c
new file mode 100644
index 000000000000..114bd135e06b
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/async_pf_access_test.c
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Verify that KVM's async #PF worker faults in memory with the access type of
+ * the guest access, i.e. that a guest read isn't a write fault in the host.
+ * Use userfaultfd to force the fault down the async path, and to observe both
+ * the access type and the task that triggered the fault.
+ */
+#include <fcntl.h>
+#include <pthread.h>
+#include <sys/ioctl.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+#include <linux/sizes.h>
+#include <linux/userfaultfd.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+
+#define TEST_SLOT	10
+#define TEST_GPA	SZ_4G
+#define NR_PAGES	2
+#define TIMEOUT_SECS	10
+
+static pid_t vcpu_tid;
+
+static void guest_code(u64 *read_gva, u64 *write_gva)
+{
+	/* KVM does async #PF, or its halt fallback, only with IRQs enabled. */
+	sti_nop();
+
+	READ_ONCE(*read_gva);
+	WRITE_ONCE(*write_gva, 1);
+	GUEST_DONE();
+}
+
+static void *vcpu_thread(void *vcpu)
+{
+	WRITE_ONCE(vcpu_tid, kvm_gettid());
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, NULL), UCALL_DONE);
+	return NULL;
+}
+
+static void handle_fault(int uffd, void *hva, size_t size, bool write)
+{
+	struct uffdio_zeropage zeropage = {
+		.range = { .start = (u64)hva, .len = size },
+	};
+	struct uffd_msg msg;
+
+	TEST_ASSERT(read(uffd, &msg, sizeof(msg)) == sizeof(msg),
+		    "read() of the userfault failed");
+	TEST_ASSERT_EQ(msg.event, UFFD_EVENT_PAGEFAULT);
+	TEST_ASSERT_EQ(msg.arg.pagefault.address, (u64)hva);
+
+	TEST_ASSERT(msg.arg.pagefault.feat.ptid != READ_ONCE(vcpu_tid),
+		    "Fault triggered by the vCPU, not by the async #PF worker");
+	TEST_ASSERT(!!(msg.arg.pagefault.flags & UFFD_PAGEFAULT_FLAG_WRITE) == write,
+		    "Guest %s was a %s fault in the host",
+		    write ? "write" : "read", write ? "read" : "write");
+
+	TEST_ASSERT(!ioctl(uffd, UFFDIO_ZEROPAGE, &zeropage),
+		    "UFFDIO_ZEROPAGE failed");
+}
+
+int main(void)
+{
+	struct uffdio_register reg = { .mode = UFFDIO_REGISTER_MODE_MISSING };
+	struct uffdio_api api = {
+		.api = UFFD_API,
+		.features = UFFD_FEATURE_THREAD_ID,
+	};
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	pthread_t thread;
+	size_t size;
+	void *hva;
+	gva_t gva;
+	int uffd;
+
+	uffd = syscall(__NR_userfaultfd, O_CLOEXEC);
+	__TEST_REQUIRE(uffd >= 0 && !ioctl(uffd, UFFDIO_API, &api),
+		       "userfaultfd with UFFD_FEATURE_THREAD_ID not available");
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	size = vm->page_size;
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
+				    TEST_SLOT, NR_PAGES, 0);
+	hva = addr_gpa2hva(vm, TEST_GPA);
+
+	gva = vm_unused_gva_gap(vm, NR_PAGES * size, KVM_UTIL_MIN_VADDR);
+	virt_map(vm, gva, TEST_GPA, NR_PAGES);
+	vcpu_args_set(vcpu, 2, gva, gva + size);
+
+	reg.range.start = (u64)hva;
+	reg.range.len = NR_PAGES * size;
+	TEST_ASSERT(!ioctl(uffd, UFFDIO_REGISTER, &reg), "UFFDIO_REGISTER failed");
+
+	/* Fail, don't hang, if a fault or a wakeup is lost. */
+	alarm(TIMEOUT_SECS);
+	kvm_pthread_create(&thread, NULL, vcpu_thread, vcpu);
+	handle_fault(uffd, hva, size, false);
+	handle_fault(uffd, hva + size, size, true);
+	kvm_pthread_join(thread, NULL);
+
+	kvm_close(uffd);
+	kvm_vm_free(vm);
+	return 0;
+}

-- 
2.43.0


