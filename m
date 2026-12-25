Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182430;
	b=P7C4XNdenbpTiITQ1RPNt4jvsvuP4XwEVb5ls3oq9HpHTJr1E1VxEM4H48Jtzy3LfrLn
	 RlC1e7uLj17Z+3mx4/XZKuh3dGh3WeKd52TtZFwhv8m+Y1IZpvRQKefoaEHaqk/o4gKTB
	 u4jdc/sVVs4qMWePf8mXQZRXWtjqfxmw+F8DpMoXW2hdVsUXZXYMZqPJ3BLw2XqTi1DYF
	 tAsOUjv53LaDzAIqZoIFhm6ka3mT8ahD8TNkElibp7U9FGz5/I9KrcupebejhLFoLwaqg
	 mZtH30m7UxwbLGU6E7dWnH3BR1dL8tdl/3uZ8sA82VCRod/cX5GOlGmU4QJ2w6CyDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
	b=h2l6m5qsTFdS1j+OklYaQc+j6uWM5STCwxAx6buhnQfidQmCtKqTC5mHUlsqgj+JewLU
	 B/FY0LB8tnudHiOmge1iqHPC4rVSUU4tmaeqrylEBFgH+xskNrwVlCnvKqqwqwOZe1Zov
	 pWijiacyld3h7Qfbn4lq3TwZ0L8PvKTIplc/s4a4Se3FPAzI2rmTqDwgeX4gQ6BritNBO
	 2AUhVVcYhlh2O+K1Rft4QJ+dRJYe9zfCuEjCNUEfvdSRyxT6S+chO4EYg67g8Fj78tAgE
	 y88mSSGe2QVBOc6TFsoZQJTHhCnTtOvLmYMy1otXghSX741AlvEMNWswpBzDb4LQapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5845606A31F
	for <linux-s390@vger.kernel.org>; Fri, 25 Dec 2026 07:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5845606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so4242454eec.1
        for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 23:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182429; x=1798787229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=UEvVnlhAtS4ngggWqF/U3fP0NSZptgwOoun6q4B+8+uyVGXb5soKIj2qiEHbpnb6u6
         iNQTdXl5jGyHF3Qc5P0Yt9NxJrgA026yrqRXDI22Fzr/ugE0SoFkxiK6Xl+xpq3dZWEB
         0EHgJI+ZkXXr3GMgSDAgyc/OXxWJT+9FXfbjEmMdS5ao9IKwZnM6sDAWjbeo7gRRv+DS
         MBxfSRfjm+gcvRbAOn6YllqLC8frCQ8snZdocWLzgsx289in+n3VGNtrYmDDEPsebsax
         wz+6Fv5mmi7o5bU2CxPI19aIzQIlZ8Oa81+Xls7ja2rf9ujJOjtIhIBrEvgwn3neibIL
         FLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182429; x=1798787229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=pjXQJt2aabya7ejS9hF7aLX+gDoDim8A01MS9yGw+EHzIHj+RkYZGeECQ5x0orQrs8
         lAeig5XZPJ/SwRY5tzSl90XILAr1J7XksWMTz6YeSY/FkJqndPy0D4prB2iRIYLBZLpV
         ybHyTqnjCfu/HDv5taCXIcW073rJ4jHH4FVImM75i40pUnNUL1ndj2GrZ75VkKpytiXQ
         Kdz+OEG2KRLeElCnsUcS7s7YDIY4n0hhWyP2kvd/UQh0OoBld0bGQdoebnp9j0EH6axV
         YWi2pRKW2pz0xQERS8goUYAyV1JwyDodiy9xBtJGwrkHpICgEGRnhNXtXMflGWKLrlJs
         x54w==
X-Forwarded-Encrypted: i=1; AL+hErHDCXC82PhhQIe2S+oNHo/DIEtKh0h3xNMxO8n+Kidp2TsW77YQ1p4fumMfZKsg/e4czAYVCzzSCOjp@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ/9DO6bl0wBcDZs7XvNgBw3jnMhveXUp8ZwQiF/Umxx0RCfo1
	ie0f7Ul+GROVpt7XUdEvdlmj5H44WDdbpsj6oBfpFSzOuRP7c1cMAwS6
X-Gm-Gg: AZFdTZd1G8PBUguNghRNG1wnKiDr3rnWTp2Dw812R2nl6NI4DkQLdGNNVqGpeN3y4EZ
	6rG73+XPAKAlhKAoJJaucwyhfcrWuvaffAgAzme7apOCTA6ER9bCo5BPfFprpTOY084hcyLpIzq
	fnWdf1XsJBOT1WYmQWdUsCy85/jsGzYvpu8OfGO4Mly01MIAJQcC8bKPXLTO4htAbXRdhrn15+i
	3TY4m/VSiis/jXcPX7PNsW42axPXsDPbcWy2pDYjWfpU2a+0HOxnJUuhmDbQzIe+bIkdd4JjjvR
	QUtFAUo7YVfUHztRviOK5UURceR4ZG8JZloO4mPkgurEjQr9HLzxZL5xwORCPmHxsm1Ffg+zCE4
	Fps6mhaw34ORiygDYdoZ7m06isHB0t9uGfpC3W8rEx6w/F0sQX3Y3KY2vcMZxiPnqIAbdQDFcu4
	k+wChrO6B5yE5BCsTjS6kw6m6ov3ijDerCPSg2SpKduncaj6gN88pvOrYWT+OaEbnA6opYYRPWj
	V4JIcjTFjpz+fV+INrYsf1V4szL8pgKnzXH2hURLL7Z2bQaMcG30FvI3UXYd3CdbafpgBm0434R
	g0DNQ9o5U5EkMXjz063GPGNUBIusHoaBXHjl5PH8z22/HhYRTWB2qW/hDAyG20gBIA==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr15199449eec.25.1798182428938;
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm59770518eec.19.2026.12.24.23.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com
Subject: Re: [PATCH 3/3] KVM: selftests: Verify the access type of faults handled by async #PF
Date: Fri, 25 Dec 2026 15:06:56 +0800
Message-ID: <20261225070656.94723-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Daejun,

Verified x86/async_pf_access_test on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with this test (kvm_intel.ept=1):
  fails as expected ("Guest read was a write fault in the host").
- With patch 1 applied:
  passes 10/10 runs with both kvm_intel.ept=1 and kvm_intel.ept=0.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
