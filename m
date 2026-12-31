Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728801;
	b=1xzmCM6NKVjlYtSQfqzZojSsXZvDfukp+svciA3TLEtat7Tu+ZEgcYkpkbgEK4R8Uxj7
	 nUmJfnsQrn9JdbV1Cas5gPeYa5OJUKeG3SCg8NVMDuuX65y9JBMYuOugkUW+SlW1TJ4E3
	 cg7v8ogfhe9RRLBmC6VjgmyVJUnbM+wWsSMLZle0VBYX5gPGdQwgQB4N56L4mI8pMIb3D
	 YqF+8AF6mPKhJGd7wbE8vG85y4fmsM4bcjsqPQ/GMI6FMgjoIcJVNUAhOcq7GxUCCnB9T
	 Z8Bd0p88Bh4mYygAA3/LOZ9UUwa/Ard+T219WPqtzdAr3+v3w1cx1eGSmE0wlvTYEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728801;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=umI14Tu5LUSff/RrbGE7C3OWXzH17fjdQL79QWq1WwM=;
	b=JZLtkfA1I3UBFP4RS6xuqTrXu8BPsqHOAYJJsQS7NON43vhLPUyh2Oyf+icwlzKcnOpB
	 MEwyUuIoLBDCCcH6o+b0Ryu/eFaDOJgEWzDjrosSfotW8xkwpa4AeZ2qtIYDuVkKixBhp
	 qlYFZZAty9Hbo8rW8HoxhWntsWfxMei7eZfwChQ7gPCxW9SpuxWT6euOaxA77ttctRb68
	 XCqUrf3JFimf9g2y4/46R2NJrDhCzASTZhGwLEz2lvYMMID2eiJQKFgxTmyZg09J/cRd2
	 2yt6pMCBsFFV44pq8+k+Kg0vJq4EET17xpf5kME5GL9vqQ/tEg6kQbqMpBcGAkX9FRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=antgroup.com;
	spf=pass smtp.mailfrom=antgroup.com;
	dkim=pass header.d=antgroup.com header.i=@antgroup.com header.a=rsa-sha256 header.s=default header.b=bcu7d6mE;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D74606A31F;
	Thu, 31 Dec 2026 14:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=antgroup.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=antgroup.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antgroup.com header.i=@antgroup.com header.a=rsa-sha256 header.s=default header.b=bcu7d6mE
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=antgroup.com; s=default;
	t=1798728795; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=umI14Tu5LUSff/RrbGE7C3OWXzH17fjdQL79QWq1WwM=;
	b=bcu7d6mEi5kRys/4QO7GzIwqF28wIQSsGufHcO//oGPZGe6Opipwx+G2fIQr+OjPJU/k6aT5oXdU4XgrWkGBs5Tz5a3rnQzvNy4jsKGEMt3IgThXClafrVo4TZxKzECYnadvlBBLBacjtP4StHxqT/6EexD1enWxiqjgQjo9AJw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R381e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=houwenlong.hwl@antgroup.com;NM=1;PH=DS;RN=33;SR=0;TI=SMTPD_---.kaaIq7F_1798728792;
Received: from localhost(mailfrom:houwenlong.hwl@antgroup.com fp:SMTPD_---.kaaIq7F_1798728792 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 22:53:13 +0800
Date: Thu, 31 Dec 2026 22:53:12 +0800
From: Hou Wenlong <houwenlong.hwl@antgroup.com>
To: Daejun Park <pdaejun@gmail.com>
Cc: seanjc@google.com, pbonzini@redhat.com, mingo@redhat.com,
	mtosatti@redhat.com, avi@redhat.com, vgoyal@redhat.com,
	borntraeger@linux.ibm.com, frankja@linux.ibm.com,
	imbrenda@linux.ibm.com, seiden@linux.ibm.com, gra@linux.ibm.com,
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
	svens@linux.ibm.com, nsg@linux.ibm.com, freimuth@linux.ibm.com,
	maz@kernel.org, david@kernel.org, tglx@kernel.org, x86@kernel.org,
	shuah@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com,
	hpa@zytor.com, dingel@linux.vnet.ibm.com, kvm@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, zyr_ms@outlook.com,
	daejun7.park@samsung.com
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async
 #PF worker
Message-ID: <20261231145312.GA47544@k08j02272.eu95sqa>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
 <20261231035628.GA98324@k08j02272.eu95sqa>
 <20261231144336.444400-1-pdaejun@gmail.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231144336.444400-1-pdaejun@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)

On Thu, Dec 31, 2026 at 11:43:35PM +0900, Daejun Park wrote:
> Resending as plain text, the lists rejected the HTML version. Sorry for
> the noise. The question about a Fixes tag is new.
> 
> On Thu, Dec 31, 2026 at 11:56:28AM +0800, Hou Wenlong wrote:
> > For a read-only memslot, kvm_vcpu_gfn_to_hva() always
> > requests write access and thus returns KVM_HVA_ERR_RO_BAD even for a
> > read. As a result, KVM falls back to synchronous GUP before it can
> > queue the async page fault.
> 
> Thanks for catching this. You are right, the series misses that case.
> 
> > If you're planning to post a v2, could you include it in the series?
> > Alternatively, I can post the fix separately first if you prefer.
> 
> I will include it in v2 as patch 4, with you as the author. It changes
> the same kvm_setup_async_pf() arguments as patch 1, so it is easier to
> keep them together.
> 
> I would also like to add this tag to your patch, if that is fine with
> you:
> 
> Fixes: 4d8b81abc47b ("KVM: introduce readonly memslot")
> 
Hi Daejun,

Thanks for including my patch in v2. The Fixes tag looks good to me.

> Have you had a chance to test it on x86? If so, I would be happy to
> mention that in v2.
>

I tested v1 in a nested KVM guest on an AMD EPYC 7T83 host, based on
kvm/next (dac9b004693f). I also extended x86/async_pf_access_test to
cover reads from a read-only memslot.

The results were the same with kvm_amd.npt=1 and kvm_amd.npt=0.
Passes per configuration:

                         Original test   Extended test
  Unpatched kernel             0/10              0/10
  v1                          10/10              0/10
  v1 + my read-only fix       10/10             10/10

On the unpatched kernel, both tests failed in the original case.
With v1 alone, the new read-only case consistently failed with:

  Fault triggered by the vCPU, not by the async #PF worker

faultin_efault_test passed 5/5 in each configuration. I saw no kernel
warnings or oopses in L1. I also cross-compiled KVM for s390 with my
fix on top of v1, but didn't run it on s390.

For the whole series:

Tested-by: Hou Wenlong <houwenlong.hwl@antgroup.com>

Here's the incremental diff against patch 3/3. Feel free to fold it
into v2.

Thanks,
Wenlong

---
 .../selftests/kvm/x86/async_pf_access_test.c       | 34
+++++++++++++++-------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/async_pf_access_test.c
b/tools/testing/selftests/kvm/x86/async_pf_access_test.c
index 114bd135e06b..3d4884153394 100644
--- a/tools/testing/selftests/kvm/x86/async_pf_access_test.c
+++ b/tools/testing/selftests/kvm/x86/async_pf_access_test.c
@@ -3,7 +3,8 @@
  * Verify that KVM's async #PF worker faults in memory with the access
  * type of
  * the guest access, i.e. that a guest read isn't a write fault in the
  * host.
  * Use userfaultfd to force the fault down the async path, and to
  * observe both
- * the access type and the task that triggered the fault.
+ * the access type and the task that triggered the fault.  Also verify
+ * that reads from a read-only memslot use the async #PF worker.
  */
 #include <fcntl.h>
 #include <pthread.h>
@@ -19,7 +20,6 @@
 
 #define TEST_SLOT	10
 #define TEST_GPA	SZ_4G
-#define NR_PAGES	2
 #define TIMEOUT_SECS	10
 
 static pid_t vcpu_tid;
@@ -30,7 +30,8 @@ static void guest_code(u64 *read_gva, u64 *write_gva)
 	sti_nop();
 
 	READ_ONCE(*read_gva);
-	WRITE_ONCE(*write_gva, 1);
+	if (write_gva)
+		WRITE_ONCE(*write_gva, 1);
 	GUEST_DONE();
 }
 
@@ -65,7 +66,7 @@ static void handle_fault(int uffd, void *hva, size_t
size, bool write)
 		    "UFFDIO_ZEROPAGE failed");
 }
 
-int main(void)
+static void run_test(bool readonly)
 {
 	struct uffdio_register reg = { .mode =
UFFDIO_REGISTER_MODE_MISSING };
 	struct uffdio_api api = {
@@ -73,6 +74,7 @@ int main(void)
 		.features = UFFD_FEATURE_THREAD_ID,
 	};
 	struct kvm_vcpu *vcpu;
+	int nr_pages = readonly ? 1 : 2;
 	struct kvm_vm *vm;
 	pthread_t thread;
 	size_t size;
@@ -84,29 +86,41 @@ int main(void)
 	__TEST_REQUIRE(uffd >= 0 && !ioctl(uffd, UFFDIO_API, &api),
 		       "userfaultfd with UFFD_FEATURE_THREAD_ID not
available");
 
+	pr_info("Testing %s memslot\n", readonly ? "read-only" :
"writable");
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
 	size = vm->page_size;
 
 	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
-				    TEST_SLOT, NR_PAGES, 0);
+				    TEST_SLOT, nr_pages, readonly ?
KVM_MEM_READONLY : 0);
 	hva = addr_gpa2hva(vm, TEST_GPA);
 
-	gva = vm_unused_gva_gap(vm, NR_PAGES * size,
	KVM_UTIL_MIN_VADDR);
-	virt_map(vm, gva, TEST_GPA, NR_PAGES);
-	vcpu_args_set(vcpu, 2, gva, gva + size);
+	gva = vm_unused_gva_gap(vm, nr_pages * size,
KVM_UTIL_MIN_VADDR);
+	virt_map(vm, gva, TEST_GPA, nr_pages);
+	vcpu_args_set(vcpu, 2, gva, readonly ? 0 : gva + size);
 
 	reg.range.start = (u64)hva;
-	reg.range.len = NR_PAGES * size;
+	reg.range.len = nr_pages * size;
 	TEST_ASSERT(!ioctl(uffd, UFFDIO_REGISTER, &reg),
"UFFDIO_REGISTER failed");
 
 	/* Fail, don't hang, if a fault or a wakeup is lost. */
 	alarm(TIMEOUT_SECS);
 	kvm_pthread_create(&thread, NULL, vcpu_thread, vcpu);
 	handle_fault(uffd, hva, size, false);
-	handle_fault(uffd, hva + size, size, true);
+	if (!readonly)
+		handle_fault(uffd, hva + size, size, true);
 	kvm_pthread_join(thread, NULL);
 
+	alarm(0);
+
 	kvm_close(uffd);
 	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	run_test(false);
+	if (kvm_has_cap(KVM_CAP_READONLY_MEM))
+		run_test(true);
+
 	return 0;
 }
 
> Best regards,
> Daejun
