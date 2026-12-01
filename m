Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796153348;
	b=tMd5epw6hljGuFFeat1n4BraRCEsvqVdy2KZfBr7mcUp6P8+pnCtPpag2RDcA/jrH+O/
	 rDafMJW1tKFKunVF35rU4a0ZassKtjUxHzTkYIsY8BxMb6pIeyRZzM9Gv9bQ99d7pJZhm
	 zZwv47QMgto7shm4FGpu/qvQbvEmPajgdhrK90BCHj/z2bm2veTzH3u8cbEl3mHKJWDan
	 SQ9AKTecwQt+5oBnH0uLVRhxptZU8dKtkuPLRkbuh97wXZN8RBCCxFxQ5CAOM7ehlvl7C
	 Lk/+IbdkWM3wo365RJdOhRl/X4LNShne2/HS97QXynl3dmNRKXwDufVlQZLFhd1CEMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
	b=BA2qsDrvfPOwsdBXfNzgVgOGQvNfxiP354+LbskpCAG8J7vzBeCmnK9s2PElqaUSvYJJ
	 SQdzQhOEVaEj2TkA/8OHgMcaaa4qtR3h9tH2jbtql1oVdmoLpbbcL2ivZ+X/1+kETv8jA
	 fRvL0v/oYkwrlGPhgzgzjLCvneIIhUThFNYkRo+6vSNI+zJ3CJZa5eIaps1VXocpdCII4
	 tiWNsQW2MjH4cXm8ZjGZwwdJzdVTpUxlZ0mgVADG0fy43GbllQLTLSmPdQzUiR5Y6s8M3
	 m/7SASuMETVSZu01U2qO26VLjZYe5Ldja+kXY8cgt3yX4OuhVwAQSh0xZabcAMA+7bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa12MEvR;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B746606A31A
	for <linux-s390@vger.kernel.org>; Tue,  1 Dec 2026 19:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B746606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa12MEvR
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1716a12.0
        for <linux-s390@vger.kernel.org>; Tue, 01 Dec 2026 11:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=eCbY9HKPLkqXujwL50Ds1RHq1RjtiZkPGsnWUPa2Nhcug9xYjfHncUKoDHLO75Xj3x
         MQV34J2spnexUGLHwa8t4S975Q24DfiEzDUHMIDRWxX4SSVp7F6lZCe6plgP6XnpXBSY
         PxlWlcSZ1EvKqBrfZmjqXItSyPngVBwsnN2UzyTOJAHrNWA/p9xlcVj9rIonnGRNvrKm
         j+G0qJUXesy0Z0OHjvN9Lx6SN1mVIJ0KDfNne1FPL/ogqqFTjqGIroWm7DtX24F8Dur6
         XbN5lZCiETi0XVHg3wouritS4i0c91cDjailZM4HdjsHG+8QCpIQ+pnEIbAKkefoAwn7
         UbnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=0EJkrFzCC1g1SIxPKAsvTVA4oyPigrSxH24LPCHqNk0=;
        b=YnowaaR8UzJ2m0YT5/Y/6HvID29RBd42dGnP8LF5L2iPmbZT+u/abKxeL5qVJAqwJd
         g+/qsf2zuN25ZSAO275bsFxHqx9HgGP0Qw0kFfrtnjahPqR9CGGh5knwgCRAirZw+qzs
         fPLUAUuB2RY30Ec0F3Fi4hUt3AhrI74uPipqkgpaoEpq6NRWOw/zHL3DN2tfVdLbnA/G
         2446KDUBWaT1y2D6fAT0rEqziKQeSn+0Ggsnyumdo/tcWkwee35+lfqizA6M2X792lyX
         NWf1oCMhotTax/C6BRoEJeRrYZZukLaxfIiLyHaWXMM6sMxvAcTrerciI6JcVP5CBxf0
         RtcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=Sa12MEvRDLGHyYlsij3DRdZEMOfVzQzpyAPgJ98FF6nHjA9twssF/DebK2K6rF6Edu
         cg+3LGA4g2J0VQK2gdj4uKJbu4E4zZGJXty8N0Q5I7gGgZs0uDzpaSJqlyEinrqMFKh8
         8UkSaglb/OOKrub+tHf/MccKxqZoSFPCWiZTihil2xxr8tnDoYx34NSOuDbLQKyqOPPe
         CZxyk05HuZPAHhey2q3hgerAMnaO2BEXY1btj/eCmiWrDFsm9/55hHQ5oNSdx3kLa9Gj
         ZlQWSYHtIeAF0qKz5u0RRV6X5M++ZD8/VLMVghFsxcZA5xdu5/uC4kQaCHjXZqQEYPCI
         H7bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=ydMWrWBHhKyNzlLTweI/In4SF9uuYkz85kwPYeWpDELG2uWPAN0+3hc81QBWwrzBk0
         ya74UeTY1v4BY4b1wYSFQZhvT0VLDENnakx/7R9saEj9xo9+OCGlQdEa/1kBUdB57Udc
         WMAWDfTeZBhLPJficAnwTzvy2S4xZbCSHEWqmxjYC+KFRy1EwTJuDB21jXXS5D7g6/wc
         Oqjp3Lc4aQ6fyyBn176WKxplagFF12fFEQUvHiD9x6kkl9z9PSPgol65InOJAp1T6MqC
         VxONgAr8YAvcnY9I6hnGDbkUio4A5lcrmIdPLB1nzYAZ9Jb922w41akvokzVNtI8qwh8
         nQEQ==
X-Forwarded-Encrypted: i=1; AL+hErGu1qyHgnCECQVmDtoYlhJIiTB2vg7Iu3fyHOUwfGstPFiAAnCB7EUok2D9QxoYpUjT8msZaPN3Dme6@vger.kernel.org
X-Gm-Message-State: APuU4Z9klmEt7V/RnzTigLstCVB42rg4hLQgTt/O3mjBnSugsqJCBycv
	eWexzeK0P2U6SgG1EJh5GQkokU0iYnRA65mZG4PKO7Y4kkxiLzNNn2rR0Jap3KyzCXTl8IBUWax
	Ut2eqf40iFjbGpRWqLdCErVTLMbJLZAl8UoyU6gPs
X-Gm-Gg: AZFdTZek7+zto6b5En7h3+82fJFVIOHbd/EJZi0BzdXr4AiWhHaHCCcOG0Gz8z1VYKw
	DfAUUNKJPafA2bC2Hmsy/xANa3eK2h1GO0Wyc3qOQ6W9sWdWZLb8uWVLQ47klRcTacERmjP3dql
	6K2PJBcLwVV4MMJ01vLjMhPdGUZIdQZGzu0wamVX8vzYuDkJXJ2WOy7Khem+tsKCru2Xy9+RyfN
	xNdLE+D/4/Se4URiDs6tog4g64NCSFaOjlTR80XquJ2aNopE1xQ3zLiT0RU1x8mfTsLjZ9knst5
	YsSGuXNPZppM0hvBbR0Zq7I7oge41Zlijo9i7p1npfTcdsgHd65ER/S6clrvK9VANvd1IonZbZZ
	vgQIB92UJ7UTQt7dMeFADc/A2u3VuT1C2iECVAzKynxEwO+5Ao4CxZH0SCUDyEUv+1BlDJ8Ga2A
	AxPTauuPs9C4mtDH7Xn7x8wX3QCW0=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:08=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/29/26 21:22, Suren Baghdasaryan wrote:
> > VM_FAULT_RETRY is returned from the page fault path for two different
> > reasons.  Usually it means that the fault handler had to drop its lock,
> > typically to wait for something, and the fault has to be handled again.
> > With per-VMA locks it is also returned when the fault can not be handle=
d
> > under the per-VMA lock at all and has to be handled under mmap_lock. Th=
e
> > architecture fault handlers can not tell these two cases apart, so ever=
y
> > VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> > retry under mmap_lock.
>
> I think having a separate return value makes sense.
>
> just wondering, whether something like
>
> VM_FAULT_NEED_MM_LOCK
>
> would be clearer while we are at it.

I'm open to suggestions, hence marked it as RFC. To be clear, this is
not urgent or critical. I just wanted to post it early to get some
feedback.
Thanks!

>
> --
> Cheers,
>
> David
