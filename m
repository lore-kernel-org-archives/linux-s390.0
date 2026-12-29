Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508677;
	b=ryvYX4qBDQaXqw3L8cgR+mxb5JEVM7uqIMnQDwRDoAZIUOEE+GrVEhj2SOt2AO4FbSLA
	 K7gHMFiGUVvqgGHUiaIirP/6EjhW0FBlzB5t00xZSSRUK2qfaBqSYUv88uvNKPq3aHisI
	 BJv8G+6ke5pn8T0LKMLHeCODaCds+qFDav8lFAYZiJLd+9Q9PAHLaJV7FrhUOGxxZ6V+K
	 5wo2uDKT+IHcqbiJuZTnxdVNoHawxCE8mN/G/0vQ9UKUHh9RTR3WpylRClWWFtmLL+lsg
	 Sk0Iel77/AmpYTQ4ae9RlOZJeR4YaQq5VvXwoq/jgP0Q8HEIat+KhBei9F0V97qWBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:User-Agent:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
	b=DbIN91x56R77632AKQ3mAyB3Fz55D+Lg8sReP79CKVVw5K3lDnNE/W/L18wAHXgmIeUi
	 ltU/PbOi/k6NN6iOWlX0bTNQB1yEi0QlhIo909/Z0Nf7jT5fIJMTCA0iKvGj+qvYVNBkw
	 bOhc6iySv7zjzH9oeQD1qmVJAEUfNE7ae7Amsgo4vlhV3c9xDTLpXmBrVQVwIqMbCw9gs
	 Qem6ipLpg3FHE9VfEmqHjRRtCSWUCSgEn11I8jMto/4IeP1ap0Fu4UoxAK0smYC0+Q6Bp
	 MtD7Nh6j4qjdvD4t+TUTnxZeA3vlQvQgHHKv6Elhl9MeN7DQE+nTsWND0X620QLMfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EDTNdI/G";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31F2606A335
	for <linux-s390@vger.kernel.org>; Tue, 29 Dec 2026 01:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EDTNdI/G
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804a635d4eso7015289b6e.2
        for <linux-s390@vger.kernel.org>; Mon, 28 Dec 2026 17:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508676; x=1799113476; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=EDTNdI/GWt2eBySmDuPRgFeoghAt7tlmPBl93lcnVjN656EaTb1XdkerLJQ4GGFqD8
         OpHC5HrbLV2fb3MreD5EhI4LtCtH+sDnPYEAzfxiW/xnzD1ZW7FebykGcLxOuTmCyAGQ
         05M3ssppVoleqMMWTV7xHjWuznPdAXno2QR1VFwUMKy1flF0RicYWDDqGvXa5Gi/dcep
         G0HSxzvHh7iIUEHgMO/WIMs82MBbA/9NqBSarEKa9ytvSnO/BBFx2i+gyTwznB9/3kR7
         zNdXBOsdkQm3qsGwckJ/7beV2juMjixnoRiyWZCt7YeaX3sDXWudWvboc6hHwh8xUgcL
         kcUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508676; x=1799113476;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=QAYtEy8ymyNAR0gXj+wMBMRI8bRzdbkacwUYo/t0Xjf2CnM5gbxs0gF2M9mGhrmZwd
         A0Zo/A6Tu9f7sR607vuefV82usT3LxveP6d4NyFMLZleAYXaI0ODX8Wz491PC6XmujdC
         Kg+AH9vwn/+9stjYeU3WJD6ta4UPdWjKINmBHuWx+0qcQSiCVxw9xm8cSE6Z2y4wPMNr
         ZpEFX37Fkkl6XaKCZeVTRPKds1pKOZghAFWvdHUhxsdk5y5HlLrYoFojlf8KP7U45YHO
         y7Um3OT58eq6ND7p/UDToNoiw1kq6DsQ05Enr2gjE4nZT4cNmUW5Gg+lp6tIM2QU50LY
         rgCg==
X-Forwarded-Encrypted: i=1; AL+hErH/ZTxc3mU+RDPzGlXMyM/tjMLUvcZ0QB9X9sz82A6Vu5Mp7l43oaGjOQoN5FL590hlpcQ4p8Z8jX/3@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ/sOeGLHoeFlHwf7oobxJ74UtzXvZmYnOXZC2Gv6jM1VHbH5d
	UqxBYQc9cSMXYfdVPOKmrIxVnS8LbIK1C3IstttbaztgC8IMjwXai6S4+V/MD1Vp3vlZHOnh25t
	S+WcYqYodJQ==
X-Received: from iowa7.prod.google.com ([2002:a05:6602:1487:b0:9ea:d3e5:958d])
 (user=wfelipe job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a4:b0:580:3512:e07f
 with SMTP id 5614622812f47-589a3ea390emr17784561b6e.21.1798508675479; Mon, 28
 Dec 2026 17:44:35 -0800 (PST)
Date: Tue, 29 Dec 2026 01:44:33 +0000
In-Reply-To: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
 (Geert Uytterhoeven's message of "Wed, 23 Dec 2026 14:22:50 +0100")
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
 <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Message-ID: <p973pkukkghq.fsf@wfelipe-west1.c.googlers.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
From: Wilson Felipe Pereira <wfelipe@google.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	"Maciej =?utf-8?Q?=C5=BBenczykowski?=" <maze@google.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-23 14:22 +0100, Geert Uytterhoeven wrote:

Hi Geert,

> Hi Wilson,
>
> On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
>> Currently, s390 has the ability to configure the maximum kernel command
>> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
>> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>>
>> In some use cases, such as netboot kernels, rootfs configurations, or
>> larger initramfs setups, a larger command line size is required. While
>> for embedded workloads, it can be reduced to save memory.
>>
>> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
>> init/Kconfig under General setup, and update every architecture's setup.h
>> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.
>
> Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
> arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
> upstream.
>
>> For user-space API (uapi) headers, wrap the definition in an
>> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
>> the `#else` block. When user-space headers are installed via
>> `make headers_install`, unifdef strips out the kernel section, ensuring
>> the same value as before for user-space applications including
>> `<asm/setup.h>`.
>
> Just wondering[1], what happened to "[PATCH v5 00/26] Remove
> COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
> that series were CCed here, too, but no one spoke up?
>
> Thanks!
>
> [1] I still have an earlier version of [2] in my local tree, so I saw conflicts
> [2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

I wasn't aware of those patches and I was wondering if they were still
used. I can follow up "[PATCH v5 00/26] Remove COMMAND_LINE_SIZE from
uapi" patch series and resend them here.

Thanks!

wfelipe
