Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959844;
	b=wj6cm80V+8Nm7XT71xbB7PAjcOdKQUqpSO9IfYfMkX/hRRa7UX7u4Ds6ESEL7AKEXemj
	 qV7yazEMCL6n1NeMbRSjwI/NubpBY+V7LybSOuowppB9BrP2rsaK7qbg1lAPz7qSprVHE
	 +gtbzNvevCmzf4neetqfdK+W6YcJERoUA+8sLGt0039iPZr5glbn1qFtrkSBYg6SmmyQt
	 8NQfsurgtilMHe8MtGdVJZp632TXMHdOjR6bn5Kyw6kUwzB1pBcPoear21ZAVfjLwFoo6
	 rnMUbf/1fLRdoK4jlM8qA7z4TOxj3olCsO73+b3tgZQr8Mj41pxKPU8AlnMqIMuZU8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959844;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Y9v40TV3e0hipAhNOD9ewzp5eF1Waph4IYFWX3nOmY8=;
	b=GcWSVw+KhukNGmngkHO/A7vUb5Z0uMm8EpXGeCti3upIgshYc3vlbMKoZqcGRbYpbAvT
	 AL/J9+qZBWRLfE6L+aWt+1vBleUYaKBxuHFHHyUbgaCFIqIXmzE4yldenqhG+3o5lUwKI
	 ArS/eZZcbFjh3Dip+gpHAl32jenuS00cnNFQ5N7hHU/833f/rxSd6+dQjiTooPHL1KZ5G
	 sByy3e7J+bGrf7hM+68jQAsKwIZlbp7i8JwNmfLOTFRruNMxClcSijL5HbCYTT3lqgs7w
	 q/FMaiVX3YYnXmgdQWOEn5pylc8/cQXkJpHpURxeAf5ViBqQfpFVonPFI6JVwqvk45w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv5uScRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7682D606A334;
	Tue, 22 Dec 2026 17:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv5uScRL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797959844;
	b=bT6BRydt6ufstxv8/ah4ymIuxv9ACNSKyUpn68q+A5m7Tp2YN1SWq7tKoncg3oIGm2iE
	 nVbzKCHfCeci6OR927/YVgTA7dBJzx8IgAZ2WwTgJSlW6SNZZK4YoY3wRJoTRT9yscI+d
	 czRpLBq265Scp17nfG/9B22TAxNptrZ1GnEM4yB65Iipw7nT1gpdID/z0awCVmPJIpXo6
	 zgu/nAVU351X/uIbFp/QHfdNXIDpgEtdgt3yg4Tzk4BW5KamoM4cv+WnL5kzq7ftOtfEI
	 msDQaaEHg1+1gwp7a8dJX+3deBYaJP0CUIHBe9Fx0j6f+gFSiho3eAy9/pGl14mX4JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797959844;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Y9v40TV3e0hipAhNOD9ewzp5eF1Waph4IYFWX3nOmY8=;
	b=lIU0zw3QjDGaUqYRKzcvx/KNSTg0TUAFcCmD6FyjJLKUVdKvv44EGb3Qcn1cWrYrxUEz
	 DjpNlV3X+sKZV1nIarQ6neNvQN5vGOpqdXoruKrHscgNlpf+xfJVW2oubPHvjCsiK0N3n
	 rBAmHbHTE+wNNBKjKSK7NRP+UpfOy/8qzav8pYN2SdO6D9obt5xktgPSv++YLlljuLvH+
	 MoIPdWFtEtxAcuTwFSMF5EMy/3L62MrtPLPTAQcPYIXj9k0lJ48N+m6a41N6J2t6AjylH
	 uudfHCfoqBuZ/93t0JrUnm+vJ9xtBeXGEbZWJczvXHw32YDPZ/LkNPHpkrz7Th0cz2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEA7F1F000DA;
	Tue, 22 Dec 2026 17:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959844;
	bh=Y9v40TV3e0hipAhNOD9ewzp5eF1Waph4IYFWX3nOmY8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Pv5uScRLpe2UFg5Ti6m6A1sxYp3+rMbLqT7+3CSNMorvq/mN4R56UmlnWTkWe9ADS
	 xSQD7/HOVaAGGBnvXvwg2+X9r91nMCCQruW9BDELn1SvdEuyNzXwU6cYnnU2YtVUc7
	 PDU9TwFDch1k+rszhxnNllrgnBnfIHVXXqg3rSNPioYkltJ0zATQQxrTnXwtq7eLol
	 7NZn0lPcLpyXRBgkPVBWwZZ3in41m1qvV0nv3wUvjcPmpa7SfMpzB3ZM5x4kGtE3rk
	 zL85+K5DUa1hJ9kwMWRE8aCE65f0Enkl2OYDZS1bEfYsNbmYGl33OaMEuhTYSIiEls
	 P/hdbIchFrUzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C2E656A16;
	Tue, 22 Dec 2026 17:17:23 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async
 #PF worker
Date: Wed, 23 Dec 2026 02:17:22 +0900
Message-Id: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIAKKwKmsC/x3MSwqAMAwA0atI1gZsFAWvIi6iphr80moRxLtbX
 L7FzANenIqHOnnASVCv+xZh0gT6ibdRUIdooIxKQ5TjHFbkw6ITHtDytZweczKF5b6irOggloc
 Tq/d/bdr3/QDIDA+mZQAAAA==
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
 pdaejun@gmail.com, zyr_ms@outlook.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797959842; l=1973;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=74AkirYiJr/alWK5HbBioe5OKiyEq1d87MwTq50l9og=;
 b=Wg+qYaBxSqbMgJ/Z8kVssp7hFbep+ivgZAQqrSPL7rstkzShJQxEbD54ff7OC52zPGxxvEG44
 XJ12/1mzCZTBPxdthyXQfLyEb8vyN20o/wDyd2JnN+I91Jp1J9q8OUd
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

Make KVM's async #PF worker use the access type of the guest fault, on
x86 (patch 1) and s390 (patch 2). Patch 3 is a regression test for
patch 1.

Tested on AMD, nested, with NPT enabled and disabled: the new test, the
reporter's program, all x86 KVM selftests and KVM-unit-tests. The same
tests fail as on v7.4-rc5: x86/fix_hypercall_test,
x86/svm_nested_efer_test, svm_pause_filter and, with NPT disabled,
x86/hyperv_tlb_flush [1]. On bare metal, fix_hypercall_test passes and
svm_pause_filter fails too.

Patch 2 is only compile tested, so a run on s390 would be welcome. With
pfault on, guest reads of a cold MAP_PRIVATE file mapping should no
longer add Anonymous memory to the VMM.

Vivek Goyal posted the same idea for x86 in 2020 [2].

[1] https://lore.kernel.org/kvm/bb63796e-37ad-4c88-a4cb-198bd6da65e3@redhat.com
[2] https://lore.kernel.org/kvm/20200616214847.24482-4-vgoyal@redhat.com

---
Daejun Park (3):
      KVM: Don't treat guest reads as writes in the async #PF worker
      KVM: s390: Don't treat guest reads as writes in the async #PF worker
      KVM: selftests: Verify the access type of faults handled by async #PF

 arch/s390/kvm/arm64/arm.h                          |   2 +-
 arch/s390/kvm/gmap/faultin.c                       |   4 +-
 arch/s390/kvm/s390/s390.c                          |   5 +-
 arch/s390/kvm/s390/s390.h                          |   2 +-
 arch/x86/kvm/mmu/mmu.c                             |   3 +-
 include/linux/kvm_host.h                           |   4 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/async_pf_access_test.c       | 112 +++++++++++++++++++++
 virt/kvm/async_pf.c                                |   7 +-
 9 files changed, 130 insertions(+), 10 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261223-kvm-apf-read-faults-3214fac7204b

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


