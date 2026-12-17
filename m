Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486444;
	b=dniX4btK2OZPXj9FLNYmi5bGZ/AHmns7f0Rj06NjH95QioOnBivOcrGd1F53RMXU9yDD
	 aS4fqz3CyYeFVmCCxOQNoMdBbFF339dOQZjy/zYykmdVo8GP0XD9dQdy2wzvGBzD/+GUn
	 M6g40lTANn37nk2rWSmhzc/rVTSm2yHebQAF/212gK8/eZx+OtOx3kwjGbg51IY2RRMvM
	 TwPV6NbmItrWkDdw53BiX6ZoOkBKFel8ZWrrmivmLH6mlbFNVPK9Hadiq3IOPl+B76SPn
	 chgKsbSBdTL5tQm2twS+l7HxO/lZlyjl2AvsxhpgclyCl/2aHyE650FNDkDhaAcWcnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
	b=1RC4ZoHa7tlvC8LJb292HnXcAVvccCHmhm0WX95kJ00QJ8Ni8bpcKnPcMx9QMlj8pskx
	 zFxwS0OT7jVHl5zvPe05ShcsqY9EB7Ef8a0RSl4UhaJDNtNJFj1ylDDqsqJ0vhV6YG5h+
	 BgVcRW2+ELl43pQy+4O3kNj7nFZzW0PhNdrYWyH9Gox8cSIVNS8gAf/xaHA97+/hpkqjj
	 TXQ5+UCxlk08fGSE66CHzJZosZYLNJnoEkh50a0pAQkjUX76lyDQxd6uNkyRy0wjPeX7/
	 kgm5iRyg/F13O0TzQknluDLKQ6nzLU0T8LbmKQpMhK6A0lhyWXOQOMsIED9VmwhHTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1l6KkpL;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08701606A31D
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08701606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1l6KkpL
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a486ff73aso1197433eec.0
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486442; x=1798091242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=d1l6KkpLTgBMPd2Z4FU5gaSWc8rV043qcybkohjsgJNtlCxwPmwjPOx8jvpD6xJ7LH
         ebbuRE9fmSoNeAWKh/gUwfy7Klw8bibZmRgp2+32+gvBvX4TOTCz1sdG1reKGG8YKOX5
         4/GZ/CX+OR9OZCMZ5rY7S/UoJldYcfzhUu50C1ApiklEonjYBIGKszVXTht6Cu+y7UCW
         ODB4ty/AYwq3RYYlaORzPMBKw3/h66ucQXbdjIKp2KXyU5uI0Gvkz4/g2I6takbKkERq
         6ZoHJUpU3y6TBglFL7xhrSkaFZbz0CpNfEYuyujOwCULP5ACE1MFeLCxAnyjv83VLic0
         r3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486442; x=1798091242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=Oy2dKopcHGPaEWi0DJzFUxGf8Ov6CIvh2WRa5PKXGYZ02ax7N6UwlBmdc9PrnfURuw
         FsnCHuhcwMcKRvV948Ktxczj7lOzBMzgb6Nhk4AHmcl5K/HMx34++ZnRi9PY0NQHIv5F
         9Yx7X1q8N69GYXuVwePVHC28X4KITOOGV0+qklr2XIXazRAJGZDLKnlrWupsVwhrXdlp
         C0LhLNlz0cOcvZfez+xC4TQnldhphQpkA6YGnUPE7pQakvLwRRnrhBzo4EyRuClGVwDM
         nhQhljv1JWGYQbXOOzpDtnucmqfBlSE8xI2OXcdLXAl0JHT7GGDYJ5hSIrcikgKB0ecO
         SYYw==
X-Forwarded-Encrypted: i=1; AL+hErGRhDcLoUEyBmu2m4UbyFlCWYkjWBBUmdQW1GNuwziqqlLf6+lNAF6iVkY0FJpd7CUhl0L9Nu041kim@vger.kernel.org
X-Gm-Message-State: AB4q+uGYGgs127ghcIQyWImz/r4bOc3ha9Mnlg8HdfNHi3JmOxAESqn+
	Wke0MJ/bMyAAaNSFwOIaPBjdb+Wv+ONVw1Kdfa34FWozd+swCGxw2S5CmNONWN52L5ySeoUXMHr
	uY785wXqnqg==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a2c5:b0:38a:45de:f6d6
 with SMTP id 5a478bee46e88-38a725f2b25mr916684eec.19.1797486441743; Wed, 16
 Dec 2026 21:47:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:24 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-10-irogers@google.com>
Subject: [RFC PATCH v6 09/15] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

_parse_objcopy_command() lists the value-less objcopy options so the
tokenizer does not consume the following positional argument as their
value. -g (--strip-debug) is missing, so for

  objcopy -g vdso.so.dbg vdso.so

vdso.so.dbg is taken as the value of -g and vdso.so is reported as the
input. CmdFile.get_dependencies() then drops vdso.so as a self-cycle,
silently omitting vdso.so.dbg and the vDSO sources from the SBOM.

The same already happens for arch/arc/lib/Makefile, which strips
libgcc.a with --strip-debug.

Add -g and --strip-debug to the flag options and cover both spellings in
the savedcmd parser tests. The s390 vDSO strip rule switches from -S to
-g in a following patch so that function symbols are kept in vdso.so.

Fixes: a1a248adf1b0 ("scripts/sbom: add command parsers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../savedcmd_parser/command_parser_registry.py         |  5 ++++-
 scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py   | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
index a48040b2c13c..82ca0f6d91f7 100644
--- a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
+++ b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
@@ -82,7 +82,10 @@ def _parse_compound_command(command: str) -> list[PathStr]:
 
 
 def _parse_objcopy_command(command: str) -> list[PathStr]:
-    command_parts = tokenize_single_command(command, flag_options=["-S", "-w"])
+    # Value-less options must be listed, otherwise the tokenizer consumes the
+    # following positional (the input file) as their value. -g/--strip-debug
+    # are used by e.g. the s390 vDSO strip rule.
+    command_parts = tokenize_single_command(command, flag_options=["-S", "-w", "-g", "--strip-debug"])
     positionals = [part.value for part in command_parts if isinstance(part, Positional)]
     # expect positionals to be ['objcopy', input_file] or ['objcopy', input_file, output_file]
     return [positionals[1]]
diff --git a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
index 93787a1cd156..1b0b4371209c 100644
--- a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
+++ b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
@@ -234,6 +234,16 @@ class TestSavedCmdParser(unittest.TestCase):
         expected = "vmlinux.unstripped"
         self._assert_parsing(cmd, expected)
 
+    def test_objcopy_strip_debug(self):
+        cmd = "objcopy -g arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
+    def test_objcopy_strip_debug_long(self):
+        cmd = "objcopy --strip-debug arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
     # strip command tests
     def test_strip(self):
         cmd = "strip --strip-debug -o drivers/firmware/efi/libstub/mem.stub.o drivers/firmware/efi/libstub/mem.o"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

