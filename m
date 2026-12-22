Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960468;
	b=xseoOVEmiWFLyZbwjZwoQLMn6PUC4MrvI/Hfiysgy3NksIGoJNGOcV88QBBuVKJJU+3C
	 ZFx22lxGraumzIVvURE5HRC0OaZi9WRxILCXAIfQ0P77bO26YlM59dRKA0zIqMcfJBN+d
	 2iXuvPc+awRtjEjXiQwjaUsm+SMza5RKqlY0AikhSrhJeFA+eAIriOdsKMpvHlsiuZksA
	 2y2UKSKuekG/vkEeDFDPw8e4eodAGohkKhyL/9G51RjAkzmJX8ZAI6IV1DX1FSQEM5hR9
	 JgThRzc6aMGYky0cBR010StyDuoJ0VbBdRm0cMAhCwwLIpRM4qAmC7mrJx1YAQKMRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V8XZ28om17kTdPwl20pLv/8NPZsxUSGCS4L2MPW7SwU=;
	b=sDuzsKG4eigE2HFMoJ1wx5uuG9nL7QUlY22gVgW2PfEhXqq79dS9GP82ga5oCtM+OiFu
	 3tmOwkByc1FKef1/BiVsMkbHzahh8K5CHe8u0vZdnRL4kBF+AzFdwDXJtPqVmUJEsApZM
	 AkVVoSxL3JWtsU42yAFpf5fC+Ah5KsLIsXbCpV7mRiq+Ksc3zCbJAjaIr772ipsy69I2Q
	 WyOfxC5CTdNn9JXfsWip/TM5dkRNYFQOPhmxEwQZ5D8J3ZU5X4uB5mUcdAARaAVic8x4n
	 2FkowhtkRZ6/GE7Hx+oriXVk2KwhDtaM5a9F874GutRna/QmM9b14Kc1pMYEj05OEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgkPl601;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87184606A31A;
	Tue, 22 Dec 2026 17:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgkPl601
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223FD1F000DA;
	Tue, 22 Dec 2026 17:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960468;
	bh=V8XZ28om17kTdPwl20pLv/8NPZsxUSGCS4L2MPW7SwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KgkPl6011wVJfmXErkGUYQDFkBHPK2ESkc9WEOuMMjraURuM4MwYRXaAR7iY4TtH9
	 vMwm4WA2kzyPM5OZPmXVb3SbaJUo5wiF+HII9u0r2RbS/MF8im7RyV1deHGT9P8Y+G
	 9ZoDb4BNCF2v3maPPzuuAdwYaGeKiQ+lMUO6tTziuuL64AGcWXfXpOH5EvF8D5aZfg
	 yBcTlo6Cr/e5v9W+CvMWq6nohljMmMLg25KquDmbxdEe2rU2kIiWy5ZQqkMctli66d
	 VahOM9mtKxO+fjZetPjG8eeMlCDv9EhoFv87dpvn5vBCTnwikzSCXtc2t/CLJFQfOz
	 05UWSbjvPPqZg==
Message-ID: <sashiko-outbox-284725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] KVM: selftests: Verify the access type of faults
 handled by async #PF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
 <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:27:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: cross-PID-namespace TID comparison in
  handle_fault()
--

commit 1380a70aeefa64e50bb1097acb773f321483036d
Author: Daejun Park <daejun7.park@samsung.com>

KVM: selftests: Verify the access type of faults handled by async #PF

This commit adds an x86 KVM selftest that uses userfaultfd to verify that
KVM's async #PF worker handles guest read and write faults with matching
host access types and from a task other than the vCPU thread.

> diff --git a/tools/testing/selftests/kvm/x86/async_pf_access_test.c b/too=
ls/testing/selftests/kvm/x86/async_pf_access_test.c
> new file mode 100644
> index 0000000000000..114bd135e06be
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/async_pf_access_test.c

[ ... ]

> +static void *vcpu_thread(void *vcpu)
> +{
> +	WRITE_ONCE(vcpu_tid, kvm_gettid());
> +
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_EQ(get_ucall(vcpu, NULL), UCALL_DONE);
> +	return NULL;
> +}
> +
> +static void handle_fault(int uffd, void *hva, size_t size, bool write)
> +{
> +	struct uffdio_zeropage zeropage =3D {
> +		.range =3D { .start =3D (u64)hva, .len =3D size },
> +	};
> +	struct uffd_msg msg;
> +
> +	TEST_ASSERT(read(uffd, &msg, sizeof(msg)) =3D=3D sizeof(msg),
> +		    "read() of the userfault failed");
> +	TEST_ASSERT_EQ(msg.event, UFFD_EVENT_PAGEFAULT);
> +	TEST_ASSERT_EQ(msg.arg.pagefault.address, (u64)hva);
> +
> +	TEST_ASSERT(msg.arg.pagefault.feat.ptid !=3D READ_ONCE(vcpu_tid),
> +		    "Fault triggered by the vCPU, not by the async #PF worker");

[Severity: Low]
Can comparing msg.arg.pagefault.feat.ptid against vcpu_tid fail spuriously
when the test runs inside a non-initial PID namespace?

vcpu_thread() records vcpu_tid via kvm_gettid() in the test's PID
namespace.  When async_pf_execute() faults the page from a kworker,
userfault_msg() sets feat.ptid with task_pid_vnr(current) in init_pid_ns,
and userfaultfd_ctx_read() passes it to userspace untranslated.

If the child-namespace vcpu_tid numerically matches the kworker's
init_pid_ns PID, the assertion fails even though the async #PF worker
handled the fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-kvm-apf-re=
ad-faults-v1-0-6264215e2c1c@samsung.com?part=3D3
