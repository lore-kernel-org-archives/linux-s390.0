Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686775;
	b=cckO5RS1oHVGt2Q83qElFuOkK6dzJgBbcndaVCeQzXr7NQVtjVIr1Pk4t/wwEzts7PlS
	 7+dt34kwMQiBGu9ItICYKkI4PgKuLHA2pyMFQJI0CjE0c2hbuD1+ouLhpo2KcAOVChf2K
	 2B/4CwJU03EWrrTZPZwo9q1AHy8TWiG+3SfeaY9VgD/qtfo96+h6b0PymTX1YYCmetyGe
	 dzFGxMprHRvq2gucxciKqSPunKbjYTW2VCG/AONywyfzRXhz7QMKNT7gdWKEQPOcFFvHE
	 QdKU52YP6vZk/4qDF7UnJDlMAPJZFIE90zTE35WQYy7Yqe1leOuHvrgTfPVILdFyfuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wJif+BycU61Guhn/lC+LPPpjPyV5kGbQV5Ap2cDRQeE=;
	b=nWMAIwA8lohs4ct+L63HOtRdATni2q6enqAHEE/TQHrWLIaRfnfK1YPXdbLQbXvmeIz5
	 F5rW9kQq53ADIK6xNHml122eypuZbr+OTSRH7J3+FGOZXaUYWcsQzJBYvzzcZVMbmEN2s
	 2qKZf3IhjAD4LbVp78fg9LVJF+dWOaCt6w17Jn5/ePhhIN1KxrqigVr8xCiyTzaWakin2
	 E7l6oqqa78q+osUK+cLmBLHzAaYjqq6j0jy8axscvMW000TFH3x+TmXjsfEiGVQW8f0iN
	 XKVoJAVdbKrt4nOnKPL1dVFVTgRRQiaNuIK8sw0yxJhD79ySE6VpKCnPE3QdzKKv3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXBdDd4z;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A31606A32D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 23:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A31606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXBdDd4z
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso36012605ad.3
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 15:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796686774; x=1797291574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJif+BycU61Guhn/lC+LPPpjPyV5kGbQV5Ap2cDRQeE=;
        b=bXBdDd4zsdJDkTRcFVHLvuI/pPxxMKuB6tKIp5b31+reBR33/6EdPqNMEScr3a2aDQ
         /med3AGSRd0pA4GudAjcbrU4bCnOootQ+6//3AUq8rL2bLLI+e+dJGJScZ1784zVY8bK
         bxMQsWaV6FbaifAsmFeJkMiRj81UZLENAI0507E0H6+LxkbgmSBMXh/bTKAPlzkOuNLj
         Ho3tSTIogRaeR5xtK4AWYhULr4XabAJU8aNdzrOn5ix2HLgT1Hc45oddbtLHXS8FeUPL
         77IvHhBfCr6tE97FzQgMBj1uMAH8k4R5AMH2rCq2/TWFu2WOhqgnAxLSmgbm6DEjzp9J
         5ngA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686774; x=1797291574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJif+BycU61Guhn/lC+LPPpjPyV5kGbQV5Ap2cDRQeE=;
        b=kqQsPMoG/DqqY1/rx06aJiHDarjhYIJ7wCuztq4OU632qz5MDcsfAFP7JudldC9HFZ
         enaFYqHD9FkKUA+hyGJjz4FvW7SyXOUoPaF7mKUVMifkJ8EX+hatG1xi3oK9ZtJn1Wac
         dDvypNusOlS4W4ujVLz3uUSs8lptMkDCk9Eu5Dx5s6Fr4qmDCcu/eX0FH6Aiw67jkUpi
         6Zfq89Q/Y5UEIvSztAMduHhQ9PbogKSJTeuauFFw+ijcccd6z7HKfWEFroPbCAh0rYPY
         Od9Hbq4eAcq7KNO1S0X7W1qsHh7g8d1pxHn9rPTacx56/Q35woH7eQIWPe4uYnVE3ii3
         3rmw==
X-Forwarded-Encrypted: i=1; AL+hErFJbseIUAQDPI5RwCHa2aEgaQ+alDXezhbYfQhJ5+WeDRh6sgQ/m6vEt2vwudYEyFWZIV5NIohtqAE3@vger.kernel.org
X-Gm-Message-State: AB4q+uEGVd6Xk+VTfD6jcwP/Nyx/Eu4CAsCDKmIFG6Y8badDhxYrGcRv
	kN54k//eFi1H7/OD6ahCgXeLJXkFWTzaJadaBh0RrlKKnyqNoVnZcE/FHzp1s15fmRIcUVVxHjq
	1vEgT+A==
X-Received: from plbjj10.prod.google.com ([2002:a17:903:48a:b0:2f0:3cba:8a51])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:da90:b0:2ed:69b:9e76
 with SMTP id d9443c01a7336-2f1ba17776bmr113890855ad.28.1796686773924; Mon, 07
 Dec 2026 15:39:33 -0800 (PST)
Date: Mon, 7 Dec 2026 15:39:33 -0800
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
Message-ID: <axdDtfjUWevtCBtK@seanjc-mac.roam.internal>
Subject: Re: [PATCH 0/2] fix new ioeventfd testcase for s390
From: Sean Christopherson <seanjc@google.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>, 
	Janosch Frank <frankja@linux.ibm.com>, Claudio Imbrenda <imbrenda@linux.ibm.com>, 
	linux-s390@vger.kernel.org, Thanos Makatos <thanos.makatos@nutanix.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Halil Pasic <pasic@linux.ibm.com>
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Christian Borntraeger wrote:
> Sean,
> 
> this was a new failure in CI for linux-next and here is a fix and an LLM
> created s390 variant.

Ugh, my bad.  I looked at the KVM side of things because I was surprised that s390
supported IOEVENTFD, but I completely spaced the selftest.

> The alternative would be to skip this test on s390 and write a separate
> testcase for s390.

If you're happy with it, I'll take these on top.  The #ifdefs aren't too bad.
