Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807563;
	b=ScbLvELDNU3LZhdHp2Fh4NGx1ffC5X7sMDEllpimUHqXGR1RIw7ER2AiEwoA2xIMlGGU
	 7dLJ2WIOforeLKOb7D8AXjTlPF07CeNZuivyqYcunJFQPrMtNL+bTTl3m8O9NQ3BhyljG
	 UtLzqgsYJ/LDN3YIa5mGAVAQ6mvbj0icnJFyzrNZd+QHcLm7GJAzweBhyhuCK6l6amSpb
	 FSpDzmc0yvtO2pI2iPJ8YpIl/C2IrrQVv4WtUfDY/vMRoMhXhi7mfZU7M5CgNJL+nWMvD
	 u4S1NVthx9VPsYkrI7/bzMmKk0HgeiV6GA7JHnUlCy8jCbGdDUgzvzey9ga0gyGb9jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UHiGbqCuRsP2tmBPSP01fH2M84AeAIBP6UFv6htNd/8=;
	b=FpHmaJbEdxo3A3GVMPFDsEg0DyZyY355W+1jQLOAZp9Knu0xxgFQGHz6GyzHylRqSaWu
	 RiBq21GIn12S8r0E7IED6dCViGHFW8308oTPPKpVh0lhTTKcBJu1xJNJBay97AAL6ul7C
	 N7Prrqy9OjRYtN5W8bFW6SVbjUXHrmW/ucpyTy1d9tAsUE47tQzaitj1dqJbSDsWPg8Hi
	 ilHUA9war4fiAD9azNS8z+MBcga2ZttVUvR859nzF/6odgwB6dy78VRMTX42wKREC7aKV
	 3d6EXNmch8f2VeA4ALyNbNmaCP6QuEJLajf9KKzMJ/10j93DWCm50zYSd678WKFJzUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSQJ19u2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4135E606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 09:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSQJ19u2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95941F0092B;
	Wed,  9 Dec 2026 09:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807563;
	bh=UHiGbqCuRsP2tmBPSP01fH2M84AeAIBP6UFv6htNd/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FSQJ19u2xgbKyu1osO3N5KHhiOjh6w43kGi+7mYHd4qkD97a9N2NlLhzlYr+5nANV
	 03lDHrn/eVhP2bIq6fSx6TJOwYh1Wz8yW5XHtUtoHXelqQ3tzEBVEhUSj2OsQAOrD3
	 zJW7QI5i0tfpkROYRh1gC/9KJ6DxabWloDwi85rpfSHB9FK/FU0dpN6NsrIkXBqYKL
	 dB2Nv4oe8ISONzkUkq38UlX0hHDyBWAAFzicCr9ke2jq2Fx5CmgHRt3I+qE635oDsH
	 aTR5xZs2J5AZ5Lxg1pQ7aK5FRAzHsjvmA9nLA7IdOxsBrKotcpvQxjjGrdmpZ+cD6L
	 wV+tJsdx/lswA==
Message-ID: <sashiko-outbox-258357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] s390/kprobes: Ignore per events from user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209080247.2906800-2-svens@linux.ibm.com>
References: <20261209080247.2906800-1-svens@linux.ibm.com>
 <20261209080247.2906800-2-svens@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 09:12:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] s390/kprobes: commit subject says PER events instead of user
  exceptions
- [Low] s390/kprobes: missing Fixes trailer for commit 2a0a5b2299b9
--

commit cd982f03e198531d2f79a9d88e38d7277eca922a
Author: Sven Schnelle <svens@linux.ibm.com>

> s390/kprobes: Ignore per events from user space

[Severity: Low]
Is the subject line accurate?  Executing opcode 0x0002 in user space
triggers an illegal-operation exception via illegal_op() and
notify_die(DIE_BPT, ...), not a PER event.

The user_mode(regs) check in kprobe_exceptions_notify() also ignores all
user-space die notifications (DIE_BPT, DIE_SSTEP, and DIE_TRAP), so a
subject like "s390/kprobes: Ignore exceptions from user space" would match
both the commit body and the diff.

>
> In case user space executes opcode 0x0002 from an address that matches
> a kernel kprobe, the kprobe exception handler assumes that this
> exception was caused by a kprobe in the kernel. Add the missing
> user_mode() check to fix this.
>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>

[Severity: Low]
Commit 2a0a5b2299b9 ("s390/uprobes: architecture backend for uprobes")
changed illegal_op() to send user-mode DIE_BPT notifications for opcode
0x0002, exposing the missing user_mode(regs) check in
kprobe_exceptions_notify().  Should this include:

  Fixes: 2a0a5b2299b9 ("s390/uprobes: architecture backend for uprobes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080247.2906=
800-1-svens@linux.ibm.com?part=3D1
