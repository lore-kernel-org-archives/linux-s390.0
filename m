Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375299;
	b=MZyiGZ6QK3z7vrTGzdMKULrdQpZB6wuRvu0cmuxALodCx4C82s2K55mGDDjEuzdfQLX0
	 R6H19Fu5UEo7DEepmm4W18mL4ZjpmnxkxYWNuPOWKnfRMtd8ZileSTXcOqbyWbFgojztk
	 SeC5aY8p6KrPFLCzt/gxvoEtoDGcJgxiuJ+YqcZdaGhiYQE0khD+fKFbwY3KFfnbmpaMF
	 9sjm5Ln3RzN+ylymFB2ATxz66azlnt2AKqQuABmffxiUIHpDUQK+IQLBgPabBN1mP15p+
	 3vF/e8oevPET6Puli3cYuOEjHS4zayDlRQjrwLG+LjHTLW9KY7/0x0NPdqnwfoNaLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8pZrpIaCBixwXTKT4oK5MVXbRtCR/Y/B4dQzhoZRK3I=;
	b=BdbfOfHi39KdcliLAYBbDd9jvhWbsB4/uUOJU6z7EcPQRFiXAxtmXpWzZ3NBX4Sdeavh
	 uu5qIZnnhJAkiVz70waLiQtBZ1jkvcq/fK0A0MkEBV3nXaRgDs6U4XtZDMu7x163dQLI4
	 bTgD8YANf7P5NDQHkJDnZ1MDC6pQtUfJiCDRzabelvqkO/JDDKipqA8lqaB/kxrwQzRAK
	 NxVEjiTbJmIDHidLj2qCigvGMW07PeR5a40wPB6SZozHnqDB5mIH6OZAmh2LtDh5jfbv0
	 IJsY2xoV+ayvAENii777u94I4uVNOZNQ7YdjSflEVmIXCTAVScedGQ1UnWCoXSmdMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FUMSPy7G;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93E5606A31F
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 22:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FUMSPy7G
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso14239845ad.0
        for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 14:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797375298; x=1797980098; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8pZrpIaCBixwXTKT4oK5MVXbRtCR/Y/B4dQzhoZRK3I=;
        b=FUMSPy7GTEnwH7rVdOiazqwk+0geDJiEsWBF3zrHSqWpHtzHLqv4rd6GqbdQHd3GEy
         uOpqSbVOl1QxjLjvzjzxf7WtVqCdXypvYPlTy94VNBGYQ2VBw70CkDpylF1oPN1d5GEW
         Mvs+Eg5TVA/cv41ha0TReGut0vU1XEExMxTQyybKUiFpc7GluNWuacPC8mGZo40AAoPG
         ByiLoiq3wcyenLnguE9sh8H9sh8uImD1YxfxuJ8cGG2OmcnhoPXzQXgoL5wW1qFG6x4s
         zJk3/fDNjJiWzf+VH6Lx1ANBJaJPtevtvIRm1RIt88E5Tz3huMMQImCIRKc9RKGr22iT
         BjMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375298; x=1797980098;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8pZrpIaCBixwXTKT4oK5MVXbRtCR/Y/B4dQzhoZRK3I=;
        b=xAKLqPgsi16iD/yMatzewkIrZ6BZT91CGS5cT3sOi6jUOZEPVd5fTGs9io+2zgze0s
         ws0fasyqRGXQHbRB0YVp5EIRDRYuiMPN8W/EPhPRa0rY6ZLfqO1V3B0fKWxJERoyfB8m
         tMJO9EuApLrzLzENvos4DcHi+Dx8qgE1y2QqbfsG2DW+HvispYJ3Qa0Ow/d4YZiOf/qc
         NLXUmv8/1asKCLtUrbboZpiojgB0vrazZHdGpaguKvYDiv4+/E3hvFCZ5f16BiFrFUjV
         yIFFu1MHHoRDHv3p+F/vAt7ca6XwOTIknr2RgJ65qbI4q8Uh+/1zsPesogcxGiVHl/Dy
         xfwg==
X-Forwarded-Encrypted: i=1; AL+hErFQxUEYxr29v1g8N0698Boh9GOYK0KgDmB9EWzIdBKzxvh2Rr0WQV3bxRz04cO+YxXzZshrMC7ZdgFG@vger.kernel.org
X-Gm-Message-State: AB4q+uEwYuxt9qjenUkPL2Bof9yFZE7T0RmDGgCdhSZZ5Bys1i5XHCZ/
	TzMGTiHKv45sBf+9PxkMVhGoIE4sAWbrvKy9ieyEtxxs6AKqHwaxbEATciUH6WkgJliEbALrL2p
	Dy5druQ==
X-Received: from pjje6.prod.google.com ([2002:a17:90a:6306:b0:3b4:119b:5835])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3d8f:b0:3b1:bee2:223d
 with SMTP id 98e67ed59e1d1-3b9461b920fmr718452a91.53.1797375297774; Tue, 15
 Dec 2026 14:54:57 -0800 (PST)
Date: Tue, 15 Dec 2026 14:54:53 -0800
In-Reply-To: <20261207115051.152083-1-borntraeger@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <179737525000.22753.6712548049480607864.b4-ty@b4>
Subject: Re: [PATCH 0/2] fix new ioeventfd testcase for s390
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>, 
	Janosch Frank <frankja@linux.ibm.com>, Claudio Imbrenda <imbrenda@linux.ibm.com>, 
	linux-s390@vger.kernel.org, Thanos Makatos <thanos.makatos@nutanix.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Halil Pasic <pasic@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"

On Mon, 07 Dec 2026 12:50:47 +0100, Christian Borntraeger wrote:
> Sean,
> 
> this was a new failure in CI for linux-next and here is a fix and an LLM
> created s390 variant.
> 
> The alternative would be to skip this test on s390 and write a
> separate testcase for s390.
> 
> [...]

For the record, applied to kvm-x86 generic (sometime last week).  Thanks!

[1/2] KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
      https://github.com/kvm-x86/linux/commit/0038a05f9578
[2/2] KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390
      https://github.com/kvm-x86/linux/commit/5a6d05a6b8f3

--
https://github.com/kvm-x86/linux/tree/next
