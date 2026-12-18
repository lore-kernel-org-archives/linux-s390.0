Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611933;
	b=SOJ+KzaMwAj8Pw//+NrR4rNN/uzVFJsSyRaYnGOul9oH0l0b0zz/L82gCcx/YIhdM0/a
	 kj3jTDkId6kBmls2zZXbVRRwqsLq9BmcKaasr3ehVFqoGup5YuZ9TeeEv0Fv3f51kMNr7
	 c3UFj6P7lwtD+/mqmNSucDzCOV1MBuJM4f3Yz73P2L2tPgoGPcG8brE0m2NNQLtVn4CMx
	 C7W/u6mS44/wVx/JdAZdbEDyNC/pOf2KvivZiIKn6BU05jj9WCPgs7O+c1sIRCFjzDJZa
	 ik5bkGy2AMbAeMvSac1h61eilPDq/vUChunr3JDzOx0H+VRYPhQ88AvSzBbvkbdDOHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611933;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
	b=pVG65HYEt0Iea3Agfmle+c2QhS/XVwS5MTAnqq6/J86BDLbSjEoq2OBJ80sHH03eiYIt
	 7SeBtv5X3RIXFUy77HvSK8KvObZOJ8nRyqmQ67ilYLt6ObVHpbNC5yYonSCkVz6J84p6w
	 /vvGoeNV9IlHAoMMN7008RbBu+Chvo+dAOGFv9l1h1oEM10vatplBfdOMwes1tNXzc3Sp
	 4z/oJxe4731J18dEcS/0Y+vy1iBVnKAiDnjqBcsrCIlO9h/58N41B1Fsl2Qs7TNeN23+p
	 CGYk0ze9/7KA8hcU2pKPVXQoXHown8tp7RWPLOOBjgDXMflpsSZaRiBQU1gNTwBfGjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RW2UhZ2c;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UBIhtkdO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60810606A332
	for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 16:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60810606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RW2UhZ2c;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UBIhtkdO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797611931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
	b=RW2UhZ2cY1cdSZmsqOJvPoAZv7Y4najS2lxS6wYADbjtZRElpmQo1VHRhgCBWnDPxfFIEU
	zsBeH6qolc1nivAqnryz0TXSDgoO0jVlbRYnSn9Y5ZncGZAzTt1+mgOSBuKXarZRKMeTrw
	tMYVQ4r0yPAyhk41GVTzhEadU2iVCrA=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-55-pSDMFq-bPeqS_69SJqdKxA-1; Fri, 18 Dec 2026 16:38:49 +0000
X-MC-Unique: pSDMFq-bPeqS_69SJqdKxA-1
X-Mimecast-MFC-AGG-ID: pSDMFq-bPeqS_69SJqdKxA_1797611928
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f5837cf9c8so272225ad.0
        for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 08:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611928; cv=none;
        d=google.com; s=arc-20260327;
        b=N20OajlH5/rO6YmEyfULWJW1TWXI1Y+c8L9XXbqSsRqfQUwI2CGL4RIFhHNIEznkvy
         AMhQQm7CmqjeqXjt7NnyMliJbmTGvJtTQY5dOeZGQYErMYlS7wW+Y3Gg8Cm5UxmKutQw
         q6oUWMvhTJ54rFLcZ8g9dtZPVv8nFc2559xkR2udDS2A+MV+bC4kP/Moijj3WOKnCDjx
         slo+f23UShML6ZUUZDAArtmw4DtrIaHHdvsF/oDH67+hbJ8rrH364uYfYJCcVHRgvLtB
         IYstKTcwGDjUQOxEktN859ZiTh0TAvNlggUhmiajnRzpMEU6HQh2Ws2tVbLsCijSXsYf
         MfCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
        fh=ZzBIOpflDUGr8Xqn6KiQ4jNE0V5Xot0oQghOQfNtUE8=;
        b=SEJaFLQiG447SKB7oZgpHFO7RE/4sdXKRvNDfmH8sZb1/Lny8egoPuJtFMqxgDKGYv
         n6tM4qBHBLSlQCL89NfdXlraEHqKt+DKr/v573pQ4y6zleQQUZmog2Ma3uOVUxFTeh2j
         PI795uKIUkqrLEHoAS5wkL6lV3H7emArgEKshoYnoMb4ko4Ewgln0ei8hLxYh6elVL7h
         K9rMXkoEqqjOCv4Qq5zO/GFXfmZVppF9ypcDPs3PWGu98gQw7C4ccR3YsF3ILMiPVaJV
         LG5yPF11ibYaiSQNvz+o4oYAPQRbSAk4iPseUWohfNgNdLSfNIqzbsn/5vxqMN0L/SWn
         aGBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797611928; x=1798216728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
        b=UBIhtkdO5TDEZbqzURxVXpXy+QXAtixHeSIYBBjs+3yLtT2l/tVaq62AvKdZF4SUld
         7bdO6KnSdnylIUFWnXTL7a1mW+dLrib+k3cLs1tmXqK/cENy7Ztpv7iqbLYxPEjaCN3n
         W9cptV7ffO9sM7kxwTr04D3IASE/eH4SkjXwDY+nCbful3AUt/8PrIMI1XAVTwABE8uh
         WJy9h5NPp/kze/IOSeN4ZnWp9Uo3A/qayRMjOP0pG7Hoe5QZu5rRuG6cMIokUrAvSGK2
         OZtLqBd8DxjuVc0FsJSlmIw3nJkhPOMN50pDOVyaOgtyi5w5aAompz0UhDlb8cp3SCEa
         P97Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611928; x=1798216728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
        b=gxRs6i7AqS0+EwVpXSqa/ifaubvMKcp9hl36wC1HBaen9m28UR+qxdsd5ts+4Fb6St
         caGTEGrHBePXBgnEiDwyfIIARf3VRe6GjQhkKBK5CAEOz1/nakLBnFD4x3A03JyyjCj2
         xwqV4FyZOSMNiHaw1VD6+Pj2cde+Uo46/AIbl7RvWEn4fnZPhXlP93Y1vE46NCwtWvXW
         IPs7Z89PEMmcThTUoY9STpox3mDgdxpEOFbqXgRg70JoGDR5eze31yMYWwlVr0Hv6BRe
         v1BfWQ5xC2NqkjYencic6+MzhZjYnkeHdARvYIpuHdk2FHjFMn5mvhjh96j0NRNBy+Os
         mSYQ==
X-Forwarded-Encrypted: i=1; AL+hErF78nuLDKbJAUpZMfMpXznC40neUeSEgDV+A+rl2UK3klraqf4hwMxhG6DzJNXmnPaS0v/Y/gkT2dMZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGraaU22hRB73iZCttJNwPdt5yBqaDQSb7rLZswZ6XmJYYv5fmx
	w0SKSrS4ka0OwHeDtFmhuAsb9tOcDnkBx/55SBfpniDQ7Tc5P1jcSmcyKfZT/bKVcy1ZT1SgtF/
	/qkbSqS9BJnBljCRLcHFXsCJToSSaAE0llFOmtl5kLn50L99iUgZ9qwclklkLoSFyLxjCwdG7DZ
	jMijyjleX6yM+c4FuXOS6xew0u0PvnkTKSo5QZww==
X-Gm-Gg: AZFdTZdKev7sYGrGj9GSiCnk1ndauWRr2V4FPA7+rhptvMdsk5J/N9aqNhSdHadugXx
	j5zNvQVTtnTRzG38vec418WGNl7AJurmEhQ0ah5V00Fmixrabw7Y2sWERTEBvXhqoMHfjH27lKR
	X98HH5sY7FCAe0c/N37qsml0UdW99u0HGhpOT9o5sCBW81OHB+lfTYT4FewLAX5AUkQ/7sTjDGM
	mLYlMSEYzqPo+z4LApIVjbj4EoPGZHKIzMZJZdOgQ7Tvg1T9YnxuJdPL3DQJ5OAIQ6O9OBt3pbg
	Bg7q+O43HiTAfkmnfdtvFylEgIM8Cnc=
X-Received: by 2002:a17:902:f684:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f56b3e2f27mr29633945ad.4.1797611928327;
        Fri, 18 Dec 2026 08:38:48 -0800 (PST)
X-Received: by 2002:a17:902:f684:b0:2f0:6b8c:deac with SMTP id
 d9443c01a7336-2f56b3e2f27mr29633355ad.4.1797611927365; Fri, 18 Dec 2026
 08:38:47 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210154702.50581-1-borntraeger@linux.ibm.com>
In-Reply-To: <20261210154702.50581-1-borntraeger@linux.ibm.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:38:35 +0100
X-Gm-Features: Aa3M54qqHGqU-16DiwcEPDG1R7EAXxmxdAytCfbaZOOwxkGMc1jOpaTNTxsiHC4
Message-ID: <CABgObfbKmk0meaz0mC459ViZ5niC6nCTC59VbCD3a4AMRgQHGg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: s390: Features and fixes for 7.5
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, Janosch Frank <frankja@linux.ibm.com>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, David Hildenbrand <david@kernel.org>, 
	linux-s390 <linux-s390@vger.kernel.org>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Christoph Schlameuss <schlameuss@linux.ibm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
	Andreas Grapentin <gra@linux.ibm.com>, Gautam Gala <ggala@linux.ibm.com>, Nico Boehr <nrb@linux.ibm.com>, 
	Yvan Janssens <yvanj@cyber.gent>, Yi Lu <amatri@whu.edu.cn>, Jens Remus <jremus@linux.ibm.com>, 
	Friedrich Welter <fritz@linux.ibm.com>, Oliver Upton <oupton@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Christian Borntraeger
<borntraeger@linux.ibm.com> wrote:
>
> Paolo,
>
> please pull the following changes for next (7.5). The branch is based on
> Linux 7.4-rc5. It contains Oliver's topic branch kvm-arm64/sysregs-s390
> (merged unmodified), which is why there are some arm64 changes in the
> diffstat. These come via the kvmarm tree as well, so git will dedup
> them.
>
> There is no conflict with current master from my side.
>
> Further s390 fixes for 7.4 are not part of this pull request. They go
> via the kvm-s390-master tags.
>
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa752=
44:
>
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git  tags=
/kvm-s390-next-7.5-1
>
> for you to fetch changes up to ef4fdfd1713fe14064e974d45737c83aa218d93d:
>
>   KVM: s390: Fix stale comments (2026-12-10 14:57:02 +0100)
>
> ----------------------------------------------------------------
> KVM: s390: Features and fixes for 7.5
>
> - some selftests for fixes that went into 7.4-rc
>         - vsie ESA mode
>         - ESSA migration PGM_ADDRESSING
>         - vsie validity
>
> - arm on s390 system registers
>         - arm parts via topic branch 'kvm-arm64/sysregs-s390'
>         - remaining s390 parts
>
> - arm on s390 host interrupt handling
> - arm on s390 feature handling
> - enable hpage by default
> - Fixes
>
> - s390 changes outside of KVM, routed via kvms390 as agreed with the s390=
 maintainers
>         - machine check handling for guests
>         - host interrupt handling for SAE
>         - perf for guests
>
> ----------------------------------------------------------------

Pulled, thanks.

Paolo
